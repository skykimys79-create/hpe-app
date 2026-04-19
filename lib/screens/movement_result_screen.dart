// lib/screens/movement_result_screen.dart
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:hpe/models/movement_analysis_result.dart';
import 'package:hpe/widgets/movement_pose_painter.dart';
import 'package:hpe/models/movement_cycle_result.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:math';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class _PdfPoint extends pw.PointChartValue {
  _PdfPoint(double x, double y) : super(x, y);
}

class MovementResultScreen extends StatefulWidget {
  final MovementAnalysisResult analysisResult;
  final String patientName;
  final String patientSex;
  final String exerciseName;

  const MovementResultScreen({
    super.key,
    required this.analysisResult,
    required this.patientName,
    required this.patientSex,
    required this.exerciseName,
  });

  @override
  State<MovementResultScreen> createState() => _MovementResultScreenState();
}

class _MovementResultScreenState extends State<MovementResultScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  bool _isProcessing = false;

  final GlobalKey _diagnosisBoundaryKey = GlobalKey();
  final GlobalKey _keyFramesBoundaryKey = GlobalKey();
  final GlobalKey _graphsBoundaryKey = GlobalKey();

  late final Map<String, List<double>> _averageCycles;
  late final List<String> _graphAngleKeys;

  static const List<String> _anatomicalAngleOrder = [
    'HeadLevel', 'AAA(ear)', 'WESA', 'WESA_RIGHT', 'WESA_LEFT', 'ESHA',
    'ESHA_RIGHT', 'ESHA_LEFT', 'SSA', 'EEA(elbow)', 'WWA', 'SHKA',
    'SHKA_RIGHT', 'SHKA_LEFT', 'HHA', 'HHK_RIGHT', 'HHK_LEFT', 'HKAA',
    'HKAA_RIGHT', 'HKAA_LEFT', 'KVA', 'KVA_RIGHT', 'KVA_LEFT', 'KKA',
    'KAFA', 'KAFA_RIGHT', 'KAFA_LEFT', 'AAA(ankle)', 'AHA_RIGHT', 'AHA_LEFT',
    'FA_RIGHT', 'FA_LEFT', 'FFA',
  ];

  List<String> _sortKeysAnatomically(List<String> keys, AppLocalizations l10n) {
    final keySet = keys.toSet();
    final sortedKeys = <String>[];
    for (final anatomicalKey in _anatomicalAngleOrder) {
      if (keySet.contains(anatomicalKey)) {
        sortedKeys.add(anatomicalKey);
        keySet.remove(anatomicalKey);
      }
    }
    final remainingKeys = keySet.toList();
    remainingKeys.sort((a, b) => _getAngleDisplayName(a, l10n).compareTo(_getAngleDisplayName(b, l10n)));
    sortedKeys.addAll(remainingKeys);
    return sortedKeys;
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _averageCycles = _calculateAllAverageCycles();
    _graphAngleKeys = _sortAngleKeys(_averageCycles.keys.toList());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<double> _calculateAverageCycle(
      List<MovementCycleResult> cycles, String angleKey) {
    if (cycles.isEmpty) return [];

    final maxLength =
    cycles.map((c) => c.angleSeries[angleKey]?.length ?? 0).reduce(max);
    if (maxLength == 0) return [];
    final normalizedCycles = List<List<double>>.empty(growable: true);

    for (var cycle in cycles) {
      final original = cycle.angleSeries[angleKey];
      if (original == null || original.isEmpty) continue;

      final normalized = List<double>.filled(maxLength, 0.0);
      for (int i = 0; i < maxLength; i++) {
        final double t = (maxLength > 1) ? i / (maxLength - 1) : 0;
        final int index = (t * (original.length - 1)).round();
        normalized[i] = original[index];
      }
      normalizedCycles.add(normalized);
    }

    if (normalizedCycles.isEmpty) return [];

    final averageAngles = List<double>.filled(maxLength, 0.0);
    for (int i = 0; i < maxLength; i++) {
      double sum = 0;
      for (var normCycle in normalizedCycles) {
        sum += normCycle[i];
      }
      averageAngles[i] = sum / normalizedCycles.length;
    }

    return averageAngles;
  }

  Map<String, List<double>> _calculateAllAverageCycles() {
    final cycles = widget.analysisResult.movementCycles;
    if (cycles == null || cycles.isEmpty) return {};

    final allKeys = cycles.first.angleSeries.keys;
    final Map<String, List<double>> allAverageCycles = {};

    for (final key in allKeys) {
      allAverageCycles[key] = _calculateAverageCycle(cycles, key);
    }
    return allAverageCycles;
  }

  String _getAngleDisplayName(String key, AppLocalizations l10n) {
    final Map<String, String> names = {
      // 수평(Level) 각도
      'HeadLevel': l10n.headLevel,
      'EEA(eye)': l10n.eyeLevel,
      'AAA(ear)': l10n.earLevel,
      'MMA': l10n.mouthLevel,
      'SSA': l10n.shoulderLevel,
      'EEA(elbow)': l10n.elbowLevel,
      'WWA': l10n.wristLevel,
      'HHA': l10n.hipLevel,
      'KKA': l10n.kneeLevel,
      'AAA(ankle)': l10n.ankleLevel,
      'FFA': l10n.footLevel,
      // 관절(3점) 각도
      'WESA': l10n.elbowAngle,
      'ESHA': l10n.shoulderAngle,
      'SHKA': l10n.hipAngle,
      'HHK': l10n.hipAddAbd,
      'HKAA': l10n.kneeAngle,
      'KVA': l10n.kneeAlignment,
      'Q_ANGLE': l10n.qAngle,
      'KAFA': l10n.ankleAngle,
      'KAFA(AA)': l10n.ankleAngleAA,
      'KAHA': l10n.ankleHeelAngle,
      'AHA': l10n.heelAlignment,
      'FA': l10n.footDirection,
      // 척추/자세 각도
      'CVA': l10n.cvaName,
      'CMA': l10n.cmaName,
      'CLA': l10n.claName,
      'TKA': l10n.tkaName,
      'LLA': l10n.lumbarLordosis,
      'PTA': l10n.pelvicTilt,
      'NMA': l10n.nmaName,
      'ASA': l10n.asaName,
      'HNA': l10n.hnaName,
      'HAA': l10n.haaName,
      'VA(norse)': l10n.noseEarAngle,
      'PelvicTilt': l10n.pelvicTiltPosterior,
      'SwayRatio': l10n.swayRatio,
      'FemurRotation': l10n.femurRotation,
      'KneePosition': l10n.kneePosition,
      'HeelRise': l10n.heelRise,
      'SLR_Angle': l10n.slrTest,
      // 골프/움직임 각도
      'Spine Forward Tilt': l10n.spineForwardTilt,
      'Knee Flex': l10n.kneeFlex,
      'Shoulder Turn': l10n.shoulderTurn,
      'Hip Turn': l10n.hipTurn,
      'X-Factor': 'X-Factor',
      'Hip Rotation': l10n.hipRotationAxis,
      'Shoulder Rotation': l10n.shoulderRotationAxis,
      'Shoulder Tilt': l10n.shoulderTilt,
      'Hip Tilt': l10n.hipTilt,
      'Hip Lateral Shift': l10n.hipLateralShift,
    };
    final baseKey = key.replaceAll(RegExp(r'_((LEFT)|(RIGHT))$'), '');
    final displayName = names[baseKey] ?? key;
    if (key.endsWith('_LEFT')) return '$displayName (${l10n.leftSide})';
    if (key.endsWith('_RIGHT')) return '$displayName (${l10n.rightSide})';
    return displayName;
  }

  static const List<String> _graphAngleOrder = ['WESA', 'ESHA', 'SHKA', 'HKAA', 'KAFA'];
  List<String> _sortAngleKeys(List<String> keys) {
    final sortedKeys = <String>[];
    for (final orderedKey in _graphAngleOrder) {
      if (keys.contains(orderedKey)) {
        sortedKeys.add(orderedKey);
      } else if (keys.contains('${orderedKey}_LEFT')) {
        sortedKeys.add('${orderedKey}_LEFT');
      } else if (keys.contains('${orderedKey}_RIGHT')) {
        sortedKeys.add('${orderedKey}_RIGHT');
      }
    }
    final remaining = keys.where((k) {
      final baseKey = k.replaceAll(RegExp(r'_((LEFT)|(RIGHT))$'), '');
      return !sortedKeys.contains(k) && !_graphAngleOrder.contains(baseKey);
    }).toList()..sort();
    sortedKeys.addAll(remaining);
    return sortedKeys;
  }

  // [New Modified] 수평 비교 로직 및 값 포맷팅 함수 (StaticResultScreen과 동일 로직 적용)
  String _formatMovementAngleValue(AppLocalizations l10n, String key, double? value) {
    if (value == null) return 'N/A';

    // 1. 수평(Level) 비교 항목에 대한 처리
    if (key.contains('Level') ||
        key.contains('EEA(eye)') ||
        key.contains('AAA(ear)') ||
        key.contains('MMA') ||
        key.contains('SSA') ||
        key.contains('EEA(elbow)') ||
        key.contains('WWA') ||
        key.contains('HHA') ||
        key.contains('KKA') ||
        (key.contains('AAA(ankle)') && !key.contains('Heel')) ||
        key.contains('FFA')) {

      String comparisonText = "";
      // AngleCalculator 로직:
      // 오른쪽이 높음 (R > L) -> value > 1.0 (양수)
      // 왼쪽이 높음 (L > R) -> value < -1.0 (음수)

      if (value > 1.0) {
        comparisonText = " (R > L)";
      } else if (value < -1.0) {
        comparisonText = " (L > R)";
      }

      // 화면 출력 시에는 절대값(abs) 사용으로 항상 양수 표시 + 비교 텍스트
      return '${value.abs().toStringAsFixed(1)}°$comparisonText';
    }

    // 2. 특수 값 처리
    if (key.contains('AHA')) {
      if (value == 1.0) return l10n.outside; // or 'Outside'
      if (value == -1.0) return l10n.inside; // or 'Inside'
      return l10n.neutral; // or 'Neutral'
    }

    return '${value.toStringAsFixed(1)}°';
  }

  Future<void> _saveToDevice(AppLocalizations l10n) async {
    if (_isProcessing) return;
    setState(() => _isProcessing = true);

    try {
      final String analysisTitle = l10n.analysisMovement;
      final pdfPath = await _generatePdf(l10n, analysisTitle);
      // Windows 에서 \ 와 / 혼용 방지: 양쪽 구분자 모두 처리
      final fileName = pdfPath.replaceAll('\\', '/').split('/').last;

      Directory? directory;
      if (Platform.isAndroid) {
        directory = Directory('/storage/emulated/0/Download');
        if (!await directory.exists()) {
          try {
            directory = await getDownloadsDirectory();
          } catch (e) {
            directory = await getExternalStorageDirectory();
          }
        }
      } else if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
        try { directory = await getDownloadsDirectory(); } catch (e) { directory = await getApplicationDocumentsDirectory(); }
      } else {
        directory = await getApplicationDocumentsDirectory();
      }

      if (directory != null) {
        final savePath = '${directory.path}/$fileName';
        await File(pdfPath).copy(savePath);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.pdfSaved(savePath)),
              duration: const Duration(seconds: 4),
              action: SnackBarAction(
                label: 'OK',
                onPressed: () {},
              ),
            ),
          );
        }
      } else {
        throw Exception("저장 가능한 경로를 찾을 수 없습니다.");
      }
    } catch (e) {
      debugPrint("Error saving PDF: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.pdfSaveFailed(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  Future<void> _shareResult(AppLocalizations l10n) async {
    if (_isProcessing) return;
    setState(() => _isProcessing = true);

    try {
      final String analysisTitle = l10n.analysisMovement;
      final pdfPath = await _generatePdf(l10n, analysisTitle);

      await Share.shareXFiles(
        [XFile(pdfPath)],
        text: '$analysisTitle ${l10n.report} (${widget.patientName})',
      );
    } catch (e) {
      debugPrint("Error sharing PDF result: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${l10n.pdfShareError}: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isProcessing = false);
      }
    }
  }

  // [Modified] _generatePdf 메소드 수정: QR 코드 이미지 로드 및 헤더로 전달
  Future<String> _generatePdf(AppLocalizations l10n, String analysisTitle) async {
    final pdf = pw.Document();

    final fontData = await rootBundle.load("assets/fonts/NanumGothicRegular.ttf");
    final ttf = pw.Font.ttf(fontData);
    final theme = pw.ThemeData.withFont(base: ttf, bold: ttf, icons: ttf);

    final Map<String, pw.ImageProvider?> keyframeImages = {};
    final Map<String, ui.Size> keyframeImageSizes = {};
    for (final entry in widget.analysisResult.minAngleFramePaths.entries) {
      final key = 'min_${entry.key}';
      if (entry.value.isNotEmpty && File(entry.value).existsSync()) {
        final bytes = await File(entry.value).readAsBytes();
        keyframeImages[key] = pw.MemoryImage(bytes);
        // JPEG 실제 이미지 크기 디코딩 (스켈레톤 좌표 스케일링용)
        try {
          final codec = await ui.instantiateImageCodec(bytes);
          final frame = await codec.getNextFrame();
          keyframeImageSizes[key] = ui.Size(
            frame.image.width.toDouble(),
            frame.image.height.toDouble(),
          );
          frame.image.dispose();
          codec.dispose();
        } catch (e) {
          debugPrint('Failed to decode image size for $key: $e');
        }
      } else {
        keyframeImages[key] = null;
      }
    }
    for (final entry in widget.analysisResult.maxAngleFramePaths.entries) {
      final key = 'max_${entry.key}';
      if (entry.value.isNotEmpty && File(entry.value).existsSync()) {
        final bytes = await File(entry.value).readAsBytes();
        keyframeImages[key] = pw.MemoryImage(bytes);
        try {
          final codec = await ui.instantiateImageCodec(bytes);
          final frame = await codec.getNextFrame();
          keyframeImageSizes[key] = ui.Size(
            frame.image.width.toDouble(),
            frame.image.height.toDouble(),
          );
          frame.image.dispose();
          codec.dispose();
        } catch (e) {
          debugPrint('Failed to decode image size for $key: $e');
        }
      } else {
        keyframeImages[key] = null;
      }
    }

    final allAngleKeys = {
      ...widget.analysisResult.minAngles.keys,
      ...widget.analysisResult.maxAngles.keys
    }.toList();
    final sortedAngleKeys = _sortKeysAnatomically(allAngleKeys, l10n);

    pw.MemoryImage? backgroundImage;
    try {
      final ByteData imageBytes = await rootBundle.load('assets/images/logo.png');
      backgroundImage = pw.MemoryImage(imageBytes.buffer.asUint8List());
    } catch (e) {
      debugPrint('Failed to load background image: $e');
    }

    // [New Added] QR 코드 이미지 로드
    pw.MemoryImage? qrCodeImage;
    try {
      final ByteData qrBytes = await rootBundle.load('assets/images/qrcode.png');
      qrCodeImage = pw.MemoryImage(qrBytes.buffer.asUint8List());
    } catch (e) {
      debugPrint('Failed to load QR code image: $e');
    }

    final pageTheme = pw.PageTheme(
      pageFormat: PdfPageFormat.a4,
      theme: theme,
      buildBackground: (pw.Context context) {
        if (backgroundImage != null) {
          return pw.Center(
            child: pw.Opacity(
              opacity: 0.1,
              child: pw.Image(backgroundImage, width: PdfPageFormat.a4.width * 0.7),
            ),
          );
        }
        return pw.SizedBox();
      },
    );

    pdf.addPage(
      pw.MultiPage(
        pageTheme: pageTheme,
        // [Modified] qrCodeImage 파라미터 전달
        header: (pw.Context context) => _buildPdfHeader(context, theme, l10n, analysisTitle, qrCodeImage),
        footer: (pw.Context context) => _buildPdfFooter(context, theme),
        build: (pw.Context context) {
          return [
            _buildPdfDiagnosisTable(sortedAngleKeys, l10n),
            pw.NewPage(),
            ..._buildPdfKeyFramesWidgets(sortedAngleKeys, keyframeImages, keyframeImageSizes, l10n),
            pw.NewPage(),
            ..._buildPdfGraphsList(l10n),
          ];
        },
      ),
    );

    final tempDir = await getTemporaryDirectory();
    final fileName = 'Movement_${widget.patientName}_${DateFormat('yyyyMMdd_HHmm').format(DateTime.now())}.pdf';
    // Windows: Platform.pathSeparator = '\', '/' 혼용 방지 → join 사용
    final file = File('${tempDir.path}${Platform.pathSeparator}$fileName');
    await file.writeAsBytes(await pdf.save());

    return file.path;
  }

  // [Modified] _buildPdfHeader 메소드 수정: QR 코드 배치 로직 추가
  pw.Widget _buildPdfHeader(
      pw.Context context,
      pw.ThemeData theme,
      AppLocalizations l10n,
      String analysisTitle,
      pw.MemoryImage? qrCodeImage, // [New Added] 파라미터 추가
      ) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 10.0),
      child: pw.Column(
        children: [
          // [Modified] Stack을 사용하여 타이틀(중앙)과 QR코드(좌측) 배치
          pw.Stack(
            alignment: pw.Alignment.center,
            children: [
              // 1. QR 코드 (좌측 배치)
              if (qrCodeImage != null)
                pw.Align(
                  alignment: pw.Alignment.centerLeft,
                  child: pw.Container(
                    width: 40,
                    height: 40,
                    child: pw.Image(qrCodeImage),
                  ),
                ),

              // 2. 타이틀 (중앙 배치)
              pw.Align(
                alignment: pw.Alignment.center,
                child: pw.Text(
                  '$analysisTitle ${l10n.report}',
                  style: pw.Theme.of(context).header1,
                ),
              ),
            ],
          ),

          pw.SizedBox(height: 8),

          // 이름 정보
          pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.Text(
              '${l10n.nameLabel}: ${widget.patientName} (${widget.patientSex})',
              style: pw.Theme.of(context).header3,
            ),
          ),

          // [New Added] 이름과 날짜 사이 간격 (앞서 요청하신 스타일 반영)
          pw.SizedBox(height: 5),

          // 날짜 정보
          pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.Text(
              '${l10n.analysisDate}: ${DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now())}',
              style: pw.Theme.of(context).defaultTextStyle.copyWith(fontSize: 10),
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _buildPdfFooter(pw.Context context, pw.ThemeData theme) {
    return pw.Container(
      alignment: pw.Alignment.centerRight,
      child: pw.Text(
        'Page ${context.pageNumber} of ${context.pagesCount}',
        style: pw.Theme.of(context).defaultTextStyle.copyWith(fontSize: 9, color: PdfColors.grey600),
      ),
    );
  }

  pw.Widget _buildPdfDiagnosisTable(List<String> sortedAngleKeys, AppLocalizations l10n) {
    final headers = [l10n.measurementItem, l10n.minAngle, l10n.maxAngle];
    final data = <List<String>>[];

    for (final angleKey in sortedAngleKeys) {
      final displayName = _getAngleDisplayName(angleKey, l10n);
      final minAngle = widget.analysisResult.minAngles[angleKey];
      final maxAngle = widget.analysisResult.maxAngles[angleKey];

      // [Modified] PDF 테이블에 포맷팅 함수 적용
      data.add([
        displayName,
        _formatMovementAngleValue(l10n, angleKey, minAngle),
        _formatMovementAngleValue(l10n, angleKey, maxAngle),
      ]);
    }

    return pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Header(level: 1, text: l10n.angleRangeSummary),
          pw.Table.fromTextArray(
            headers: headers,
            data: data,
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9, color: PdfColors.white),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.blueGrey),
            cellStyle: const pw.TextStyle(fontSize: 10),
            cellAlignment: pw.Alignment.centerLeft,
            cellAlignments: {
              1: pw.Alignment.centerRight,
              2: pw.Alignment.centerRight,
            },
            border: pw.TableBorder.all(color: PdfColors.grey300, width: 1),
          ),
        ]
    );
  }

  List<pw.Widget> _buildPdfKeyFramesWidgets(List<String> sortedAngleKeys, Map<String, pw.ImageProvider?> keyframeImages, Map<String, ui.Size> keyframeImageSizes, AppLocalizations l10n) {
    final List<pw.Widget> widgets = [];
    widgets.add(pw.Header(level: 1, text: l10n.keyFramesTitle));

    final cardWidth = PdfPageFormat.a4.availableWidth / 2 * 0.95;
    final cardHeight = cardWidth / 0.8;

    final List<pw.Widget> cards = [];
    for (final angleKey in sortedAngleKeys) {
      final minTitle = '${_getAngleDisplayName(angleKey, l10n)} (Min)';
      final minImg = keyframeImages['min_$angleKey'];
      final minValue = widget.analysisResult.minAngles[angleKey];
      final minValText = _formatMovementAngleValue(l10n, angleKey, minValue);
      final minLandmarks = widget.analysisResult.minAngleLandmarkMaps[angleKey];
      final minImgSize = keyframeImageSizes['min_$angleKey'];

      final maxTitle = '${_getAngleDisplayName(angleKey, l10n)} (Max)';
      final maxImgProvider = keyframeImages['max_$angleKey'];
      final maxValue = widget.analysisResult.maxAngles[angleKey];
      final maxValText = _formatMovementAngleValue(l10n, angleKey, maxValue);
      final maxLandmarks = widget.analysisResult.maxAngleLandmarkMaps[angleKey];
      final maxImgSize = keyframeImageSizes['max_$angleKey'];

      cards.add(
          pw.Container(
            width: cardWidth,
            height: cardHeight,
            child: _buildPdfKeyFrameCard(
              minTitle, minImg, minValText, l10n,
              landmarks: minLandmarks,
              angleKey: angleKey,
              imagePixelSize: minImgSize,
            ),
          )
      );
      cards.add(
          pw.Container(
            width: cardWidth,
            height: cardHeight,
            child: _buildPdfKeyFrameCard(
              maxTitle, maxImgProvider, maxValText, l10n,
              landmarks: maxLandmarks,
              angleKey: angleKey,
              imagePixelSize: maxImgSize,
            ),
          )
      );
    }

    widgets.add(
      pw.Wrap(
        spacing: 8,
        runSpacing: 8,
        children: cards,
      ),
    );

    return widgets;
  }

  pw.Widget _buildPdfKeyFrameCard(
    String title,
    pw.ImageProvider? image,
    String valueText,
    AppLocalizations l10n, {
    Map<int, ui.Offset>? landmarks,
    String? angleKey,
    ui.Size? imagePixelSize,
  }) {
    return pw.Container(
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey300, width: 1),
        borderRadius: pw.BorderRadius.circular(4),
      ),
      child: pw.Column(
        children: [
          pw.Expanded(
            child: image != null
                ? pw.CustomPaint(
                    child: pw.Image(image, fit: pw.BoxFit.fill),
                    foregroundPainter: (landmarks != null &&
                            landmarks.isNotEmpty &&
                            angleKey != null &&
                            imagePixelSize != null)
                        ? (PdfGraphics canvas, PdfPoint size) {
                            _drawPdfSkeleton(
                              canvas, size, landmarks, angleKey,
                              imagePixelSize.width, imagePixelSize.height,
                            );
                          }
                        : null,
                  )
                : pw.Center(child: pw.Text(l10n.noImage)),
          ),
          pw.Container(
              padding: const pw.EdgeInsets.all(4),
              child: pw.Column(
                  children: [
                    pw.Text(title, style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10), textAlign: pw.TextAlign.center),
                    pw.Text(valueText, style: pw.TextStyle(color: PdfColors.purple, fontWeight: pw.FontWeight.bold, fontSize: 12)),
                  ]
              )
          ),
        ],
      ),
    );
  }

  // ─── PDF 스켈레톤 오버레이 ────────────────────────────────────────

  /// PDF 키프레임 이미지 위에 스켈레톤(점, 선, 호) 그리기.
  /// PdfGraphics 좌표계: 원점 = 좌하단, Y축 상향 (Flutter와 반대).
  /// [imgPixelW]/[imgPixelH]: JPEG 실제 픽셀 크기 (ui.instantiateImageCodec로 디코딩).
  void _drawPdfSkeleton(
    PdfGraphics canvas,
    PdfPoint size,
    Map<int, ui.Offset> landmarks,
    String angleKey,
    double imgPixelW,
    double imgPixelH,
  ) {
    final double w = size.x;  // PDF 렌더 영역 너비 (pt)
    final double h = size.y;  // PDF 렌더 영역 높이 (pt)

    // 랜드마크는 썸네일 픽셀 좌표 (480px 기준).
    // 실제 JPEG 이미지 크기로 정확하게 스케일링.
    // UI의 _KeyFrameImage와 동일한 방식: displaySize / imagePixelSize
    final double scaleX = w / imgPixelW;
    final double scaleY = h / imgPixelH;

    // Flutter Offset → PDF 좌표 변환 (Y축 반전: PDF는 좌하단이 원점)
    PdfPoint toPdf(ui.Offset o) =>
        PdfPoint(o.dx * scaleX, h - o.dy * scaleY);

    // MovementPosePainter의 angleLandmarks 매핑 사용
    final baseAngleName = angleKey.replaceAll(RegExp(r'^(min_|max_)'), '');
    final landmarkTypes = MovementPosePainter.angleLandmarks[baseAngleName];
    if (landmarkTypes == null || landmarkTypes.isEmpty) return;

    // 좌표 가져오기
    ui.Offset? getOff(int index) => landmarks[index];

    final List<PdfPoint> dotsToDraw = [];
    final double lineWidth = max(1.5, w / 120);
    final double dotRadius = max(2.5, w / 80);

    // --- 2점 각도 (수평/수직) ---
    if (landmarkTypes.length == 2) {
      final p1 = getOff(landmarkTypes[0].index);
      final p2 = getOff(landmarkTypes[1].index);
      if (p1 != null && p2 != null) {
        final pp1 = toPdf(p1);
        final pp2 = toPdf(p2);
        canvas.setStrokeColor(PdfColors.yellow);
        canvas.setLineWidth(lineWidth);
        canvas.drawLine(pp1.x, pp1.y, pp2.x, pp2.y);
        canvas.strokePath();
        dotsToDraw.addAll([pp1, pp2]);
      }
    }
    // --- 3점 각도 ---
    else if (landmarkTypes.length == 3) {
      final p1 = getOff(landmarkTypes[0].index);
      final p2 = getOff(landmarkTypes[1].index);
      final p3 = getOff(landmarkTypes[2].index);
      if (p1 != null && p2 != null && p3 != null) {
        final pp1 = toPdf(p1);
        final pp2 = toPdf(p2);
        final pp3 = toPdf(p3);
        // 호(arc) 그리기
        _drawPdfAngleArc(canvas, pp2, pp1, pp3, dotRadius * 3.5);
        // 선 그리기
        canvas.setStrokeColor(PdfColors.blue);
        canvas.setLineWidth(lineWidth);
        canvas.drawLine(pp1.x, pp1.y, pp2.x, pp2.y);
        canvas.strokePath();
        canvas.drawLine(pp2.x, pp2.y, pp3.x, pp3.y);
        canvas.strokePath();
        dotsToDraw.addAll([pp1, pp2, pp3]);
      }
    }
    // --- 측면 6점 각도 ---
    else if (landmarkTypes.length == 6) {
      // 어느 쪽이 보이는지 판별 (X좌표 비교)
      final leftShoulder = getOff(11); // PoseLandmarkType.leftShoulder
      final rightShoulder = getOff(12); // PoseLandmarkType.rightShoulder
      final isRightSideVisible =
          (rightShoulder?.dx ?? 0) < (leftShoulder?.dx ?? 0);
      final startIndex = isRightSideVisible ? 3 : 0;
      final p1 = getOff(landmarkTypes[startIndex].index);
      final p2 = getOff(landmarkTypes[startIndex + 1].index);
      final p3 = getOff(landmarkTypes[startIndex + 2].index);
      if (p1 != null && p2 != null && p3 != null) {
        final pp1 = toPdf(p1);
        final pp2 = toPdf(p2);
        final pp3 = toPdf(p3);
        _drawPdfAngleArc(canvas, pp2, pp1, pp3, dotRadius * 3.5);
        canvas.setStrokeColor(PdfColors.blue);
        canvas.setLineWidth(lineWidth);
        canvas.drawLine(pp1.x, pp1.y, pp2.x, pp2.y);
        canvas.strokePath();
        canvas.drawLine(pp2.x, pp2.y, pp3.x, pp3.y);
        canvas.strokePath();
        dotsToDraw.addAll([pp1, pp2, pp3]);
      }
    }

    // 점 그리기 (빨간색)
    canvas.setFillColor(PdfColors.red);
    for (final pt in dotsToDraw) {
      canvas.drawEllipse(pt.x, pt.y, dotRadius, dotRadius);
      canvas.fillPath();
    }
  }

  /// PDF에서 각도 호(arc)를 그리기 (반투명 흰색 부채꼴).
  void _drawPdfAngleArc(
    PdfGraphics canvas,
    PdfPoint center,
    PdfPoint p1,
    PdfPoint p2,
    double radius,
  ) {
    final angle1 = atan2(p1.y - center.y, p1.x - center.x);
    final angle2 = atan2(p2.y - center.y, p2.x - center.x);
    double sweep = angle2 - angle1;
    if (sweep > pi) sweep -= 2 * pi;
    if (sweep < -pi) sweep += 2 * pi;

    // 부채꼴 경로 생성
    canvas.saveContext();
    // 반투명 흰색 채우기
    canvas.setFillColor(PdfColor.fromInt(0x80FFFFFF));
    canvas.moveTo(center.x, center.y);
    // 호의 시작점
    canvas.lineTo(
      center.x + radius * cos(angle1),
      center.y + radius * sin(angle1),
    );
    // 호 그리기 (작은 세그먼트로 근사)
    const int segments = 20;
    for (int i = 1; i <= segments; i++) {
      final t = angle1 + sweep * i / segments;
      canvas.lineTo(
        center.x + radius * cos(t),
        center.y + radius * sin(t),
      );
    }
    canvas.closePath();
    canvas.fillPath();
    // 호 테두리
    canvas.setStrokeColor(PdfColors.white);
    canvas.setLineWidth(1.0);
    canvas.moveTo(center.x, center.y);
    canvas.lineTo(
      center.x + radius * cos(angle1),
      center.y + radius * sin(angle1),
    );
    for (int i = 1; i <= segments; i++) {
      final t = angle1 + sweep * i / segments;
      canvas.lineTo(
        center.x + radius * cos(t),
        center.y + radius * sin(t),
      );
    }
    canvas.closePath();
    canvas.strokePath();
    canvas.restoreContext();
  }

  List<pw.Widget> _buildPdfGraphsList(AppLocalizations l10n) {
    final List<pw.Widget> widgets = [];
    widgets.add(pw.Header(level: 1, text: l10n.averageCycleGraphs));

    for (final angleKey in _graphAngleKeys) {
      final avgData = _averageCycles[angleKey];
      if (avgData == null || avgData.isEmpty) continue;

      if (angleKey.contains('SHKA') || angleKey.contains('KAFA')) {
        widgets.add(pw.NewPage());
      }

      final spots = avgData
          .asMap()
          .entries
          .map((e) => _PdfPoint(
          (e.key / max(1, (avgData.length - 1))) * 100,
          e.value))
          .toList();

      final allValues = avgData;
      double minYValue = allValues.reduce(min);
      double maxYValue = allValues.reduce(max);

      if (minYValue == maxYValue) {
        minYValue -= 10;
        maxYValue += 10;
      } else {
        minYValue = (minYValue / 5).floor() * 5.0 - 5;
        maxYValue = (maxYValue / 5).ceil() * 5.0 + 5;
      }

      double horizontalInterval = ((maxYValue - minYValue) / 4).ceilToDouble();
      if (horizontalInterval <= 0) horizontalInterval = 1;

      widgets.add(
          pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 20),
              child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      _getAngleDisplayName(angleKey, l10n),
                      style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 14),
                    ),
                    pw.SizedBox(height: 10),
                    pw.Container(
                      height: 200,
                      child: pw.Chart(
                        grid: pw.CartesianGrid(
                          xAxis: pw.FixedAxis(
                            [0, 25, 50, 75, 100],
                            divisions: true,
                            format: (v) => '${v.toInt()}%',
                          ),
                          yAxis: pw.FixedAxis(
                            [minYValue, minYValue + horizontalInterval, minYValue + horizontalInterval*2, minYValue + horizontalInterval*3, maxYValue],
                            divisions: true,
                            format: (v) => v.toStringAsFixed(0),
                          ),
                        ),
                        datasets: [
                          pw.LineDataSet<_PdfPoint>(
                            data: spots,
                            color: PdfColors.purple,
                            lineWidth: 2,
                          ),
                        ],
                      ),
                    ),
                  ]
              )
          )
      );
    }
    return widgets;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    String genderDisplay = (widget.patientSex == 'Male' || widget.patientSex == '남성')
        ? l10n.male
        : l10n.female;
    String analysisTitle = l10n.analysisMovement;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
            '${widget.patientName} ($genderDisplay) - $analysisTitle'),
        actions: [
          // [기능 추가] 기기 저장 버튼
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: _isProcessing ? null : () => _saveToDevice(l10n),
            tooltip: l10n.saveToDevice,
          ),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: _isProcessing ? null : () => _shareResult(l10n),
            tooltip: l10n.shareResult,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(icon: const Icon(Icons.assessment), text: l10n.rangeOfMotion),
            Tab(icon: const Icon(Icons.camera), text: l10n.keyFramesTitle),
            Tab(icon: const Icon(Icons.show_chart), text: l10n.graphsTab),
          ],
        ),
      ),
      body: Stack(
        children: [
          SafeArea(
            top: false,
            bottom: true,
            child: TabBarView(
              controller: _tabController,
              children: [
                SingleChildScrollView(
                  child: RepaintBoundary(
                    key: _diagnosisBoundaryKey,
                    child: Container(
                      color: Colors.white,
                      child: _buildDiagnosisTab(l10n),
                    ),
                  ),
                ),
                SingleChildScrollView(
                  child: RepaintBoundary(
                    key: _keyFramesBoundaryKey,
                    child: Container(
                      color: Colors.white,
                      child: _buildKeyFramesTab(l10n),
                    ),
                  ),
                ),
                SingleChildScrollView(
                  child: RepaintBoundary(
                    key: _graphsBoundaryKey,
                    child: Container(
                      color: Colors.white,
                      child: _buildGraphsTab(l10n),
                    ),
                  ),
                ),
              ],
            ),
          ),

          if (_isProcessing)
            Container(
              color: Colors.black.withOpacity(0.5),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircularProgressIndicator(color: Colors.white),
                      const SizedBox(height: 16),
                      Text(
                        l10n.pdfGeneratingMessage,
                        style: const TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDiagnosisTab(AppLocalizations l10n) {
    final allAngleKeys = {
      ...widget.analysisResult.minAngles.keys,
      ...widget.analysisResult.maxAngles.keys
    }.toList();

    final sortedAngleKeys = _sortKeysAnatomically(allAngleKeys, l10n);

    final allRows = sortedAngleKeys.map((angleKey) {
      final displayName = _getAngleDisplayName(angleKey, l10n);
      final minAngle = widget.analysisResult.minAngles[angleKey];
      final maxAngle = widget.analysisResult.maxAngles[angleKey];

      // [Modified] 화면 테이블에 포맷팅 함수 적용
      final minAngleText = _formatMovementAngleValue(l10n, angleKey, minAngle);
      final maxAngleText = _formatMovementAngleValue(l10n, angleKey, maxAngle);

      return DataRow(
        cells: [
          DataCell(Text(displayName, style: const TextStyle(fontSize: 12))),
          DataCell(Text(minAngleText,
              style: const TextStyle(
                  fontSize: 12, fontWeight: FontWeight.bold))),
          DataCell(Text(maxAngleText,
              style: const TextStyle(
                  fontSize: 12, fontWeight: FontWeight.bold))),
        ],
      );
    }).toList();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text(
            "<Result>",
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          Text(
            l10n.angleRangeSummary,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const Divider(),
          SizedBox(
            width: double.infinity,
            child: DataTable(
              columns: [
                DataColumn(label: Text(l10n.measurementItem)),
                DataColumn(label: Text(l10n.minAngle)),
                DataColumn(label: Text(l10n.maxAngle)),
              ],
              rows: allRows,
              headingRowHeight: 40,
              dataRowMinHeight: 35,
              dataRowMaxHeight: 35,
              columnSpacing: 20,
              horizontalMargin: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKeyFramesTab(AppLocalizations l10n) {
    final allAngleKeys = {
      ...widget.analysisResult.minAngles.keys,
      ...widget.analysisResult.maxAngles.keys
    }.toList();

    final sortedAngleKeys = _sortKeysAnatomically(allAngleKeys, l10n);

    if (sortedAngleKeys.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Text(l10n.noKeyFramesFound, style: const TextStyle(fontSize: 16)),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.keyFramesTitle,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ...sortedAngleKeys.map((angleKey) {
            final minTitle = '${_getAngleDisplayName(angleKey, l10n)} (Min)';
            final minPath = widget.analysisResult.minAngleFramePaths[angleKey];
            final minValue = widget.analysisResult.minAngles[angleKey];
            final minValText = _formatMovementAngleValue(l10n, angleKey, minValue);
            final minLandmarks = widget.analysisResult.minAngleLandmarkMaps[angleKey];

            final maxTitle = '${_getAngleDisplayName(angleKey, l10n)} (Max)';
            final maxPath = widget.analysisResult.maxAngleFramePaths[angleKey];
            final maxValue = widget.analysisResult.maxAngles[angleKey];
            final maxValText = _formatMovementAngleValue(l10n, angleKey, maxValue);
            final maxLandmarks = widget.analysisResult.maxAngleLandmarkMaps[angleKey];

            return Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildKeyFrameCard(
                        title: minTitle, path: minPath, valueText: minValText,
                        l10n: l10n, landmarks: minLandmarks, angleKey: angleKey),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildKeyFrameCard(
                        title: maxTitle, path: maxPath, valueText: maxValText,
                        l10n: l10n, landmarks: maxLandmarks, angleKey: angleKey),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildKeyFrameCard({
    required String title,
    String? path,
    required String valueText,
    required AppLocalizations l10n,
    Map<int, Offset>? landmarks,
    String? angleKey,
  }) {
    Widget imageWidget;
    if (path != null && path.isNotEmpty && File(path).existsSync()) {
      if (landmarks != null && landmarks.isNotEmpty && angleKey != null) {
        imageWidget = _KeyFrameImage(
            imagePath: path, landmarks: landmarks, angleKey: angleKey, l10n: l10n);
      } else {
        imageWidget = Image.file(
          File(path),
          fit: BoxFit.fill,
          errorBuilder: (c, e, s) =>
              const Center(child: Icon(Icons.error_outline, color: Colors.red)),
        );
      }
    } else {
      imageWidget = Center(child: Text(l10n.noImage));
    }
    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 0.8 / 1.0,
            child: imageWidget,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(
              valueText,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.deepPurple),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGraphsTab(AppLocalizations l10n) {
    if (widget.analysisResult.movementCycles == null ||
        widget.analysisResult.movementCycles!.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Text(l10n.noMovementCyclesFound, style: const TextStyle(fontSize: 16)),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.graphsTab,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ..._graphAngleKeys.map((angleKey) {
            final avgData = _averageCycles[angleKey];
            return _buildAngleChart(
              title: _getAngleDisplayName(angleKey, l10n),
              avgData: avgData,
              l10n: l10n,
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildAngleChart({
    required String title,
    List<double>? avgData,
    required AppLocalizations l10n,
  }) {
    final dataList = (avgData ?? []);
    final List<FlSpot> avgSpots = dataList.asMap().entries.map((e) => FlSpot(
        e.key / max(1, (dataList.length - 1)) * 100,
        e.value))
        .toList();

    if (avgSpots.isEmpty) {
      return const SizedBox.shrink();
    }

    final allValues = (avgData ?? []);
    double minYValue = allValues.reduce(min);
    double maxYValue = allValues.reduce(max);

    if (minYValue == maxYValue) {
      minYValue -= 10;
      maxYValue += 10;
    } else {
      minYValue = (minYValue / 5).floor() * 5.0 - 5;
      maxYValue = (maxYValue / 5).ceil() * 5.0 + 5;
    }

    double horizontalInterval = ((maxYValue - minYValue) / 4).ceilToDouble();
    if (horizontalInterval <= 0) horizontalInterval = 1;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 20.0),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _buildLegendItem(Colors.deepPurple, l10n.average),
              ],
            ),
            const SizedBox(height: 16),
            AspectRatio(
              aspectRatio: 1.7,
              child: LineChart(
                LineChartData(
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 32,
                        interval: 25,
                        getTitlesWidget: (value, meta) {
                          return SideTitleWidget(
                            meta: meta,
                            space: 4,
                            child: Text('${value.toInt()}%',
                                style: const TextStyle(fontSize: 10)),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        interval: horizontalInterval,
                        getTitlesWidget: (value, meta) {
                          if (value == minYValue || value == maxYValue) {
                            return const SizedBox.shrink();
                          }
                          return Padding(
                            padding: const EdgeInsets.only(right: 4.0),
                            child: Text(
                              value.toStringAsFixed(0),
                              style: const TextStyle(fontSize: 10),
                              textAlign: TextAlign.right,
                            ),
                          );
                        },
                      ),
                    ),
                    topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                  ),
                  minX: 0,
                  maxX: 100,
                  minY: minYValue,
                  maxY: maxYValue,
                  lineBarsData: [
                    LineChartBarData(
                      spots: avgSpots,
                      isCurved: true,
                      color: Colors.deepPurple,
                      barWidth: 4,
                      dotData: const FlDotData(show: false),
                      belowBarData: BarAreaData(
                          show: true, color: Colors.deepPurple.withOpacity(0.2)),
                    ),
                  ],
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: true,
                    verticalInterval: 25,
                    drawHorizontalLine: true,
                    horizontalInterval: horizontalInterval,
                  ),
                  borderData: FlBorderData(
                      show: true,
                      border: Border.all(color: Colors.grey.shade300)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(Color color, String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0),
      child: Row(
        children: [
          Container(width: 12, height: 4, color: color),
          const SizedBox(width: 4),
          Text(text,
              style:
              const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

/// 키프레임 이미지 위에 자세 스켈레톤 overlay를 그리는 위젯.
/// headless canvas 대신 정상 Flutter 렌더링 파이프라인 사용.
/// Image.memory + ui.instantiateImageCodec으로 Windows 호환성 보장.
class _KeyFrameImage extends StatefulWidget {
  final String imagePath;
  final Map<int, Offset> landmarks;
  final String angleKey;
  final AppLocalizations l10n;

  const _KeyFrameImage({
    required this.imagePath,
    required this.landmarks,
    required this.angleKey,
    required this.l10n,
  });

  @override
  State<_KeyFrameImage> createState() => _KeyFrameImageState();
}

class _KeyFrameImageState extends State<_KeyFrameImage> {
  Uint8List? _imageBytes;
  int _imageWidthPx = 0;
  int _imageHeightPx = 0;
  bool _loading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadImage();
  }

  Future<void> _loadImage() async {
    try {
      final file = File(widget.imagePath);
      if (!file.existsSync()) {
        if (mounted) setState(() { _loading = false; _hasError = true; });
        return;
      }
      // 파일 바이트 비동기 읽기
      final bytes = await file.readAsBytes();
      // 이미지 크기 디코딩 (ui.instantiateImageCodec은 headless canvas 아님)
      final codec = await ui.instantiateImageCodec(bytes, allowUpscaling: false);
      final frame = await codec.getNextFrame();
      final w = frame.image.width;
      final h = frame.image.height;
      frame.image.dispose();
      codec.dispose();
      if (mounted) {
        setState(() {
          _imageBytes = bytes;
          _imageWidthPx = w;
          _imageHeightPx = h;
          _loading = false;
        });
      }
    } catch (e) {
      debugPrint('_KeyFrameImage load error: $e');
      if (mounted) setState(() { _loading = false; _hasError = true; });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }
    final bytes = _imageBytes;
    if (_hasError || bytes == null) {
      return const Center(
          child: Icon(Icons.broken_image, color: Colors.grey, size: 32));
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final displayW = constraints.maxWidth;
        final displayH = constraints.maxHeight.isFinite
            ? constraints.maxHeight
            : constraints.maxWidth * 1.25; // AspectRatio 0.8 fallback

        Map<int, Offset>? scaledLandmarks;
        if (_imageWidthPx > 0 && _imageHeightPx > 0) {
          final scaleX = displayW / _imageWidthPx;
          final scaleY = displayH / _imageHeightPx;
          scaledLandmarks = {
            for (final e in widget.landmarks.entries)
              e.key: Offset(e.value.dx * scaleX, e.value.dy * scaleY),
          };
        }

        return Stack(
          fit: StackFit.expand,
          children: [
            // 배경 이미지: Image.memory로 직접 바이트 렌더링 (Windows 호환)
            Image.memory(
              bytes,
              fit: BoxFit.fill,
              gaplessPlayback: true,
              errorBuilder: (c, e, s) => const Center(
                child: Icon(Icons.error_outline, color: Colors.red),
              ),
            ),
            // 스켈레톤 오버레이 (랜드마크 스케일 계산 완료 후 표시)
            if (scaledLandmarks != null)
              CustomPaint(
                painter: MovementPosePainter(
                  correctedLandmarks: scaledLandmarks,
                  imageSize: Size(
                      _imageWidthPx.toDouble(), _imageHeightPx.toDouble()),
                  angleName: widget.angleKey,
                  l10n: widget.l10n,
                ),
              ),
          ],
        );
      },
    );
  }
}