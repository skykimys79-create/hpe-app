import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:hpe/l10n/app_localizations.dart';
import '../utils/angle_calculator.dart';

class LandmarkEditScreen extends StatefulWidget {
  final File imageFile;
  // [New Modified] nullable로 변경 - 데스크톱에서는 ML Kit Pose 대신 initialLandmarks 사용
  final Pose? initialPose;
  // [New Added] 서버(MediaPipe)에서 받은 좌표를 직접 전달 (데스크톱용)
  final Map<int, Offset>? initialLandmarks;

  const LandmarkEditScreen({
    Key? key,
    required this.imageFile,
    this.initialPose,
    this.initialLandmarks,
  })  : assert(initialPose != null || initialLandmarks != null,
            'Either initialPose or initialLandmarks must be provided'),
        super(key: key);

  @override
  State<LandmarkEditScreen> createState() => _LandmarkEditScreenState();
}

class _LandmarkEditScreenState extends State<LandmarkEditScreen> {
  late Map<int, Offset> _currentLandmarks;
  ui.Image? _decodedImage;
  bool _isImageLoaded = false;

  double _poseCenterX = 0.0;

  int? _draggingLandmarkId;
  Offset _dragTouchOffset = Offset.zero;

  Offset? _currentDragTouchPosition;

  final double _touchThreshold = 30.0;

  final TransformationController _transformationController =
      TransformationController();
  bool _isImagePanEnabled = true;

  // 필터 상태 변수
  bool _showEye = false;
  bool _showNose = true;
  bool _showMouth = false;
  bool _showEar = true;
  bool _showFinger = false;

  bool _showUpper = true;
  bool _showLower = true;
  bool _showLeft = true;
  bool _showRight = true;

  final List<int> _customPointIds = [
    AngleCalculator.P_PSIS,
    AngleCalculator.P_ASIS,
    AngleCalculator.P_C7,
    AngleCalculator.P_T12,
    AngleCalculator.P_L3,
    AngleCalculator.P_S1,
  ];

  String _getPointDescription(int id, AppLocalizations l10n) {
    switch (id) {
      case AngleCalculator.P_PSIS:
        return l10n.psisDescription;
      case AngleCalculator.P_ASIS:
        return l10n.asisDescription;
      case AngleCalculator.P_C7:
        return "C7 (${l10n.neck ?? 'Neck'})";
      case AngleCalculator.P_T12:
        return "T12 (${l10n.upperBack ?? 'Mid Back'})";
      case AngleCalculator.P_L3:
        return "L3 (${l10n.waist ?? 'Waist Apex'})";
      case AngleCalculator.P_S1:
        return "S1 (${l10n.pelvis ?? 'Sacrum'})";
      default:
        return 'Point $id';
    }
  }

  int? _selectedAddId;

  @override
  void initState() {
    super.initState();
    _initializeLandmarks();
    _loadImage();
  }

  @override
  void dispose() {
    _transformationController.dispose();
    super.dispose();
  }

  void _initializeLandmarks() {
    _currentLandmarks = {};
    double minX = double.infinity;
    double maxX = double.negativeInfinity;

    if (widget.initialLandmarks != null) {
      // [New] 데스크톱 모드: 서버에서 받은 Map<int, Offset> 직접 사용
      _currentLandmarks = Map.from(widget.initialLandmarks!);
      _currentLandmarks.forEach((_, offset) {
        if (offset.dx < minX) minX = offset.dx;
        if (offset.dx > maxX) maxX = offset.dx;
      });
    } else if (widget.initialPose != null) {
      // 모바일 모드: ML Kit Pose → Map<int, Offset> 변환 (기존 로직)
      widget.initialPose!.landmarks.forEach((type, landmark) {
        _currentLandmarks[type.index] = Offset(landmark.x, landmark.y);
        if (landmark.x < minX) minX = landmark.x;
        if (landmark.x > maxX) maxX = landmark.x;
      });
    }

    if (minX == double.infinity) {
      _poseCenterX = 0.0;
    } else {
      _poseCenterX = (minX + maxX) / 2;
    }
  }

  Future<void> _loadImage() async {
    final data = await widget.imageFile.readAsBytes();
    final image = await decodeImageFromList(data);
    if (mounted) {
      setState(() {
        _decodedImage = image;
        _isImageLoaded = true;
      });
    }
  }

  bool _isLandmarkVisible(int index) {
    if (index >= 33) return true;
    final type = PoseLandmarkType.values[index];
    final name = type.name.toLowerCase();

    if (name.contains('left') && !_showLeft) return false;
    if (name.contains('right') && !_showRight) return false;

    if (_isEyeLandmark(type)) return _showEye;
    if (_isNoseLandmark(type)) return _showNose;
    if (_isMouthLandmark(type)) return _showMouth;
    if (_isEarLandmark(type)) return _showEar;
    if (_isFingerLandmark(type)) return _showFinger;
    if (_isUpperBodyLandmark(type)) return _showUpper;
    if (_isLowerBodyLandmark(type)) return _showLower;

    return true;
  }

  bool _isEyeLandmark(PoseLandmarkType type) => [
        PoseLandmarkType.leftEyeInner,
        PoseLandmarkType.leftEye,
        PoseLandmarkType.leftEyeOuter,
        PoseLandmarkType.rightEyeInner,
        PoseLandmarkType.rightEye,
        PoseLandmarkType.rightEyeOuter
      ].contains(type);
  bool _isNoseLandmark(PoseLandmarkType type) => type == PoseLandmarkType.nose;
  bool _isMouthLandmark(PoseLandmarkType type) =>
      [PoseLandmarkType.leftMouth, PoseLandmarkType.rightMouth].contains(type);
  bool _isEarLandmark(PoseLandmarkType type) =>
      [PoseLandmarkType.leftEar, PoseLandmarkType.rightEar].contains(type);
  bool _isFingerLandmark(PoseLandmarkType type) => [
        PoseLandmarkType.leftPinky,
        PoseLandmarkType.rightPinky,
        PoseLandmarkType.leftIndex,
        PoseLandmarkType.rightIndex,
        PoseLandmarkType.leftThumb,
        PoseLandmarkType.rightThumb
      ].contains(type);
  bool _isUpperBodyLandmark(PoseLandmarkType type) => [
        PoseLandmarkType.leftShoulder,
        PoseLandmarkType.rightShoulder,
        PoseLandmarkType.leftElbow,
        PoseLandmarkType.rightElbow,
        PoseLandmarkType.leftWrist,
        PoseLandmarkType.rightWrist
      ].contains(type);
  bool _isLowerBodyLandmark(PoseLandmarkType type) => [
        PoseLandmarkType.leftHip,
        PoseLandmarkType.rightHip,
        PoseLandmarkType.leftKnee,
        PoseLandmarkType.rightKnee,
        PoseLandmarkType.leftAnkle,
        PoseLandmarkType.rightAnkle,
        PoseLandmarkType.leftHeel,
        PoseLandmarkType.rightHeel,
        PoseLandmarkType.leftFootIndex,
        PoseLandmarkType.rightFootIndex
      ].contains(type);

  Map<int, Offset> _getFilteredLandmarks() {
    final Map<int, Offset> filtered = {};
    _currentLandmarks.forEach((index, offset) {
      if (_isLandmarkVisible(index)) {
        filtered[index] = offset;
      }
    });
    return filtered;
  }

  void _zoomIn() {
    final Matrix4 matrix = _transformationController.value;
    if (matrix.getMaxScaleOnAxis() < 4.0) {
      _transformationController.value = matrix.clone()..scale(1.2);
    }
  }

  void _zoomOut() {
    final Matrix4 matrix = _transformationController.value;
    if (matrix.getMaxScaleOnAxis() > 0.5) {
      _transformationController.value = matrix.clone()..scale(1 / 1.2);
    }
  }

  void _resetZoom() {
    _transformationController.value = Matrix4.identity();
  }

  void _panImage(double dx, double dy) {
    final Matrix4 currentMatrix = _transformationController.value.clone();
    currentMatrix.translate(dx, dy);
    _transformationController.value = currentMatrix;
  }

  Rect _calculateTextRect(
      Offset screenPoint, String text, double scale, double screenCenterX) {
    final bool isRightSide = screenPoint.dx > screenCenterX;
    final double xDir = isRightSide ? 1.0 : -1.0;
    final double distance = 40.0;
    final Offset anchorPos = screenPoint + Offset(xDir * distance, -20.0);
    final textSpan = TextSpan(
        text: text,
        style: const TextStyle(fontSize: 12.0, fontWeight: FontWeight.bold));
    final textPainter =
        TextPainter(text: textSpan, textDirection: TextDirection.ltr);
    textPainter.layout();
    final double drawX =
        isRightSide ? anchorPos.dx : (anchorPos.dx - textPainter.width);
    final double drawY = anchorPos.dy - (textPainter.height / 2);
    return Rect.fromLTWH(drawX, drawY, textPainter.width, textPainter.height)
        .inflate(20.0);
  }

  int? _findNearestLandmark(
      Offset touchPosition, Size displaySize, Size imageSize) {
    if (_decodedImage == null) return null;
    double minDistance = double.infinity;
    int? nearestId;

    final double scaleX = displaySize.width / imageSize.width;
    final double scaleY = displaySize.height / imageSize.height;
    final double scale = min(scaleX, scaleY);
    final double offsetX = (displaySize.width - imageSize.width * scale) / 2;
    final double offsetY = (displaySize.height - imageSize.height * scale) / 2;
    final double screenPoseCenterX = _poseCenterX * scale + offsetX;

    final visibleLandmarks = _getFilteredLandmarks();

    for (var entry in visibleLandmarks.entries) {
      final id = entry.key;
      final p = entry.value;
      final screenPoint =
          Offset(p.dx * scale + offsetX, p.dy * scale + offsetY);
      final distToDot = (touchPosition - screenPoint).distance;

      final text = _LandmarkLabelHelper.getLabel(id);
      final textRect =
          _calculateTextRect(screenPoint, text, scale, screenPoseCenterX);

      if (textRect.contains(touchPosition)) return id;

      if (distToDot < minDistance && distToDot <= _touchThreshold) {
        minDistance = distToDot;
        nearestId = id;
      }
    }
    return nearestId;
  }

  void _updateLandmarkPosition(
      Offset targetScreenPosition, Size displaySize, Size imageSize) {
    if (_draggingLandmarkId == null) return;

    final double scaleX = displaySize.width / imageSize.width;
    final double scaleY = displaySize.height / imageSize.height;
    final double scale = min(scaleX, scaleY);
    final double offsetX = (displaySize.width - imageSize.width * scale) / 2;
    final double offsetY = (displaySize.height - imageSize.height * scale) / 2;

    final double newImageX = (targetScreenPosition.dx - offsetX) / scale;
    final double newImageY = (targetScreenPosition.dy - offsetY) / scale;

    setState(() {
      _currentLandmarks[_draggingLandmarkId!] = Offset(newImageX, newImageY);
    });
  }

  void _onConfirm() {
    final filteredLandmarks = Map<int, Offset>.from(_getFilteredLandmarks());
    Navigator.of(context).pop(filteredLandmarks);
  }

  Widget _buildControlBtn(IconData icon, VoidCallback onPressed) {
    return Container(
      width: 40,
      height: 40,
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.8),
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(
                color: Colors.black26, blurRadius: 4, offset: Offset(0, 2))
          ]),
      child: IconButton(
          padding: EdgeInsets.zero,
          icon: Icon(icon, size: 24, color: Colors.black87),
          onPressed: onPressed),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final visibleLandmarks = _getFilteredLandmarks();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.editLandmarks),
        actions: [
          PopupMenuButton<int>(
            icon: Icon(Icons.add_location_alt,
                color: _selectedAddId != null ? Colors.orange : null),
            tooltip: l10n.addPelvisPoint,
            onSelected: (id) {
              setState(() => _selectedAddId = id);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text(l10n
                      .touchLocationMessage(_getPointDescription(id, l10n)))));
            },
            itemBuilder: (context) => _customPointIds.map((id) {
              bool exists = _currentLandmarks.containsKey(id);
              return PopupMenuItem(
                  value: id,
                  child: Row(children: [
                    Icon(exists ? Icons.check_circle : Icons.circle_outlined,
                        color: exists ? Colors.green : Colors.grey, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                        child: Text(_getPointDescription(id, l10n),
                            style: const TextStyle(fontSize: 14),
                            overflow: TextOverflow.ellipsis))
                  ]));
            }).toList(),
          ),
          IconButton(
              icon: const Icon(Icons.check),
              onPressed: _onConfirm,
              tooltip: l10n.confirm)
        ],
      ),
      body: _isImageLoaded && _decodedImage != null
          ? LayoutBuilder(
              builder: (context, constraints) {
                final displaySize =
                    Size(constraints.maxWidth, constraints.maxHeight);
                final imageSize = Size(_decodedImage!.width.toDouble(),
                    _decodedImage!.height.toDouble());
                final double scaleX = displaySize.width / imageSize.width;
                final double scaleY = displaySize.height / imageSize.height;
                final double scale = min(scaleX, scaleY);
                final double offsetX =
                    (displaySize.width - imageSize.width * scale) / 2;
                final double offsetY =
                    (displaySize.height - imageSize.height * scale) / 2;

                return Stack(
                  children: [
                    InteractiveViewer(
                      transformationController: _transformationController,
                      panEnabled: _isImagePanEnabled,
                      scaleEnabled: true,
                      minScale: 1.0,
                      maxScale: 5.0,
                      boundaryMargin: const EdgeInsets.all(double.infinity),
                      child: SizedBox(
                        width: displaySize.width,
                        height: displaySize.height,
                        child: Listener(
                          onPointerDown: (event) {
                            if (_selectedAddId != null) return;
                            final id = _findNearestLandmark(
                                event.localPosition, displaySize, imageSize);
                            setState(() => _isImagePanEnabled = (id == null));
                          },
                          child: GestureDetector(
                            onTapUp: (details) {
                              if (_selectedAddId != null) {
                                final double newImageX =
                                    (details.localPosition.dx - offsetX) /
                                        scale;
                                final double newImageY =
                                    (details.localPosition.dy - offsetY) /
                                        scale;
                                setState(() {
                                  _currentLandmarks[_selectedAddId!] =
                                      Offset(newImageX, newImageY);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                          content: Text(l10n.pointSetMessage(
                                              _getPointDescription(
                                                  _selectedAddId!, l10n)))));
                                  _selectedAddId = null;
                                });
                              }
                            },
                            onPanStart: (details) {
                              if (_selectedAddId != null) return;
                              final id = _findNearestLandmark(
                                  details.localPosition,
                                  displaySize,
                                  imageSize);
                              if (id != null) {
                                setState(() {
                                  _draggingLandmarkId = id;
                                  final landmarkImagePos =
                                      _currentLandmarks[id]!;
                                  final landmarkScreenPos = Offset(
                                      landmarkImagePos.dx * scale + offsetX,
                                      landmarkImagePos.dy * scale + offsetY);
                                  _dragTouchOffset =
                                      landmarkScreenPos - details.localPosition;
                                  _currentDragTouchPosition =
                                      details.localPosition;
                                });
                              }
                            },
                            onPanUpdate: (details) {
                              if (_draggingLandmarkId != null) {
                                final newTouchPos = details.localPosition;
                                _updateLandmarkPosition(
                                    newTouchPos + _dragTouchOffset,
                                    displaySize,
                                    imageSize);
                                setState(() {
                                  _currentDragTouchPosition = newTouchPos;
                                });
                              }
                            },
                            onPanEnd: (details) {
                              setState(() {
                                _draggingLandmarkId = null;
                                _dragTouchOffset = Offset.zero;
                                _isImagePanEnabled = true;
                                _currentDragTouchPosition = null;
                              });
                            },
                            child: CustomPaint(
                              size: Size.infinite,
                              painter: LandmarkEditPainter(
                                image: _decodedImage!,
                                landmarks: visibleLandmarks,
                                draggingId: _draggingLandmarkId,
                                poseCenterX: _poseCenterX,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    // [New Modified] 고정된 위치의 확대경 위젯
                    if (_draggingLandmarkId != null &&
                        _currentDragTouchPosition != null &&
                        _decodedImage != null)
                      _buildMagnifier(
                        _currentDragTouchPosition!,
                        _currentLandmarks[_draggingLandmarkId!]!,
                      ),

                    Align(
                      alignment: Alignment.bottomRight,
                      child: Padding(
                        padding:
                            const EdgeInsets.only(right: 16.0, bottom: 10.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            _buildControlBtn(Icons.add, _zoomIn),
                            _buildControlBtn(Icons.remove, _zoomOut),
                            _buildControlBtn(Icons.restart_alt, _resetZoom),
                            const SizedBox(height: 14),
                            Column(
                              children: [
                                _buildControlBtn(
                                    Icons.arrow_upward, () => _panImage(0, 50)),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    _buildControlBtn(Icons.arrow_back,
                                        () => _panImage(50, 0)),
                                    const SizedBox(width: 4),
                                    _buildControlBtn(Icons.arrow_forward,
                                        () => _panImage(-50, 0)),
                                  ],
                                ),
                                _buildControlBtn(Icons.arrow_downward,
                                    () => _panImage(0, -50)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    if (_selectedAddId != null)
                      Align(
                        alignment: Alignment.topCenter,
                        child: Container(
                          margin: const EdgeInsets.only(top: 10),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                              color: Colors.orangeAccent,
                              borderRadius: BorderRadius.circular(20)),
                          child: Text(
                              l10n.touchScreenMessage(
                                  _getPointDescription(_selectedAddId!, l10n)),
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white)),
                        ),
                      ),
                  ],
                );
              },
            )
          : const Center(child: CircularProgressIndicator()),
      bottomNavigationBar: Material(
        color: Colors.grey[100],
        elevation: 8.0,
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                color: Colors.orange.withValues(alpha: 0.18),
                child: const Text(
                  '필터로 표시된 랜드마크만 저장됩니다.',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Row(
                  children: [
                    FilterChip(
                        label: Text(l10n.filterEye),
                        selected: _showEye,
                        onSelected: (val) => setState(() => _showEye = val)),
                    const SizedBox(width: 8),
                    FilterChip(
                        label: Text(l10n.filterNose),
                        selected: _showNose,
                        onSelected: (val) => setState(() => _showNose = val)),
                    const SizedBox(width: 8),
                    FilterChip(
                        label: Text(l10n.filterMouth),
                        selected: _showMouth,
                        onSelected: (val) => setState(() => _showMouth = val)),
                    const SizedBox(width: 8),
                    FilterChip(
                        label: Text(l10n.filterEar),
                        selected: _showEar,
                        onSelected: (val) => setState(() => _showEar = val)),
                    const SizedBox(width: 8),
                    FilterChip(
                        label: Text(l10n.filterFinger),
                        selected: _showFinger,
                        onSelected: (val) => setState(() => _showFinger = val)),
                    const SizedBox(width: 8),
                    FilterChip(
                        label: Text(l10n.filterUpperBody),
                        selected: _showUpper,
                        onSelected: (val) => setState(() => _showUpper = val)),
                    const SizedBox(width: 8),
                    FilterChip(
                        label: Text(l10n.filterLowerBody),
                        selected: _showLower,
                        onSelected: (val) => setState(() => _showLower = val)),
                    const SizedBox(width: 8),
                    FilterChip(
                        label: Text(l10n.filterLeft),
                        selected: _showLeft,
                        onSelected: (val) => setState(() => _showLeft = val)),
                    const SizedBox(width: 8),
                    FilterChip(
                        label: Text(l10n.filterRight),
                        selected: _showRight,
                        onSelected: (val) => setState(() => _showRight = val)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // [New Modified] 확대경 빌더 함수 - 터치 위치 무관하게 좌측 상단 고정
  Widget _buildMagnifier(Offset touchPos, Offset landmarkImagePos) {
    const double magnifierSize = 140.0;

    // [New Modified] 단말기의 해상도에 상관없이 좌측 상단에 고정
    // (Stack 위젯 내에서 렌더링되므로, AppBar 바로 아래 기준 좌측 16px, 상단 16px 여백 확보)
    const double fixedLeftPos = 16.0;
    const double fixedTopPos = 16.0;

    return Positioned(
      left: fixedLeftPos,
      top: fixedTopPos,
      child: IgnorePointer(
        child: Column(
          children: [
            Container(
              width: magnifierSize,
              height: magnifierSize,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.deepPurple, width: 3),
                boxShadow: const [
                  BoxShadow(
                      color: Colors.black38,
                      blurRadius: 10,
                      offset: Offset(0, 5)),
                ],
              ),
              child: ClipOval(
                child: CustomPaint(
                  painter: MagnifierPainter(
                    image: _decodedImage!,
                    centerImagePos: landmarkImagePos,
                    zoomScale: 2.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LandmarkLabelHelper {
  static String getLabel(int index) {
    if (index == AngleCalculator.P_PSIS) return 'PSIS';
    if (index == AngleCalculator.P_ASIS) return 'ASIS';
    if (index == AngleCalculator.P_C7) return 'C7';
    if (index == AngleCalculator.P_T12) return 'T12';
    if (index == AngleCalculator.P_L3) return 'L3';
    if (index == AngleCalculator.P_S1) return 'S1';
    if (index >= 0 && index < PoseLandmarkType.values.length) {
      final type = PoseLandmarkType.values[index];
      String name =
          type.name.replaceAll('right', 'Rt ').replaceAll('left', 'Lt ');
      if (name.isNotEmpty) name = name[0].toUpperCase() + name.substring(1);
      return name;
    }
    return 'P$index';
  }
}

class LandmarkEditPainter extends CustomPainter {
  final ui.Image image;
  final Map<int, Offset> landmarks;
  final int? draggingId;
  final double poseCenterX;

  LandmarkEditPainter({
    required this.image,
    required this.landmarks,
    this.draggingId,
    required this.poseCenterX,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    final srcSize = Size(image.width.toDouble(), image.height.toDouble());
    final dstSize = size;
    final double scaleX = dstSize.width / srcSize.width;
    final double scaleY = dstSize.height / srcSize.height;
    final double scale = min(scaleX, scaleY);
    final double offsetX = (dstSize.width - srcSize.width * scale) / 2;
    final double offsetY = (dstSize.height - srcSize.height * scale) / 2;

    canvas.save();
    canvas.translate(offsetX, offsetY);
    canvas.scale(scale);
    canvas.drawImage(image, Offset.zero, paint);

    final rightPointPaint = Paint()
      ..color = Colors.red
      ..style = PaintingStyle.fill;
    final leftPointPaint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.fill;
    final selectedPaint = Paint()
      ..color = Colors.greenAccent
      ..style = PaintingStyle.fill;
    final customPointPaint = Paint()
      ..color = Colors.amber
      ..style = PaintingStyle.fill;
    final linePaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.5 / scale
      ..style = PaintingStyle.stroke;
    final double dotRadius = 5.0 / scale;

    landmarks.forEach((index, offset) {
      final isCustom = index >= 33;
      Paint currentPaint;
      if (index == draggingId)
        currentPaint = selectedPaint;
      else if (isCustom)
        currentPaint = customPointPaint;
      else {
        final type = PoseLandmarkType.values[index];
        currentPaint = type.name.toLowerCase().contains('left')
            ? leftPointPaint
            : rightPointPaint;
      }
      canvas.drawCircle(offset,
          index == draggingId ? dotRadius * 1.5 : dotRadius, currentPaint);
      _drawLabel(canvas, offset, index, scale, linePaint, poseCenterX);
    });
    canvas.restore();
  }

  void _drawLabel(Canvas canvas, Offset point, int index, double scale,
      Paint linePaint, double poseCenterX) {
    final text = _LandmarkLabelHelper.getLabel(index);
    final bool isRightSide = point.dx > poseCenterX;
    final double xDir = isRightSide ? 1.0 : -1.0;
    final double distance = 40.0 / scale;
    final Offset anchorPos = point + Offset(xDir * distance, -20.0 / scale);
    canvas.drawLine(point, anchorPos, linePaint);
    final double fontSize = 12.0 / scale;
    final textSpan = TextSpan(
        text: text,
        style: TextStyle(
            color: Colors.white,
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
            backgroundColor: Colors.black54));
    final textPainter =
        TextPainter(text: textSpan, textDirection: TextDirection.ltr);
    textPainter.layout();
    final double drawX =
        isRightSide ? anchorPos.dx : (anchorPos.dx - textPainter.width);
    final double drawY = anchorPos.dy - (textPainter.height / 2);
    textPainter.paint(canvas, Offset(drawX, drawY));
  }

  @override
  bool shouldRepaint(covariant LandmarkEditPainter oldDelegate) {
    return oldDelegate.landmarks != landmarks ||
        oldDelegate.draggingId != draggingId;
  }
}

class MagnifierPainter extends CustomPainter {
  final ui.Image image;
  final Offset centerImagePos;
  final double zoomScale;

  MagnifierPainter({
    required this.image,
    required this.centerImagePos,
    this.zoomScale = 2.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..filterQuality = FilterQuality.high;

    final double srcWidth = size.width / zoomScale;
    final double srcHeight = size.height / zoomScale;

    final Rect srcRect = Rect.fromCenter(
      center: centerImagePos,
      width: srcWidth,
      height: srcHeight,
    );

    final Rect dstRect = Rect.fromLTWH(0, 0, size.width, size.height);

    canvas.drawImageRect(image, srcRect, dstRect, paint);

    final crosshairPaint = Paint()
      ..color = Colors.redAccent
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final double centerX = size.width / 2;
    final double centerY = size.height / 2;
    final double crossLength = 15.0;

    canvas.drawLine(
      Offset(centerX - crossLength, centerY),
      Offset(centerX + crossLength, centerY),
      crosshairPaint,
    );
    canvas.drawLine(
      Offset(centerX, centerY - crossLength),
      Offset(centerX, centerY + crossLength),
      crosshairPaint,
    );

    final dotPaint = Paint()..color = Colors.greenAccent;
    canvas.drawCircle(Offset(centerX, centerY), 3.0, dotPaint);
  }

  @override
  bool shouldRepaint(covariant MagnifierPainter oldDelegate) {
    return oldDelegate.centerImagePos != centerImagePos ||
        oldDelegate.zoomScale != zoomScale;
  }
}
