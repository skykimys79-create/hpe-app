// lib/screens/golf_result_screen.dart
import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui show Offset;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hpe/models/golf_analysis_result.dart';
import 'package:hpe/services/golf_diagnosis_service.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/widgets/golf_pose_painter.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:math';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:hpe/screens/exercise_list_screen.dart';
import 'package:hpe/services/exercise_data_service.dart';

class _PdfPoint extends pw.PointChartValue {
  _PdfPoint(double x, double y) : super(x, y);
}

class GolfResultScreen extends StatefulWidget {
  final GolfAnalysisResult analysisResult;
  final String patientName;
  final String patientSex;
  final bool isSideView;

  const GolfResultScreen({
    super.key,
    required this.analysisResult,
    required this.patientName,
    required this.patientSex,
    required this.isSideView,
  });

  @override
  State<GolfResultScreen> createState() => _GolfResultScreenState();
}

class _GolfResultScreenState extends State<GolfResultScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late final PageController _pageController;
  int _currentPhaseIndex = 0;

  List<GolfDiagnosis> _diagnoses = [];

  final GolfDiagnosisService _diagnosisService = GolfDiagnosisService();
  final ExerciseDataService _exerciseDataService = ExerciseDataService();

  bool _isProcessing = false;

  final List<GolfSwingPhase> _phaseOrder = const [
    GolfSwingPhase.address,
    GolfSwingPhase.takeaway,
    GolfSwingPhase.backswing,
    GolfSwingPhase.top,
    GolfSwingPhase.downswing,
    GolfSwingPhase.impact,
    GolfSwingPhase.followThrough,
    GolfSwingPhase.finish,
  ];
  final List<String> _graphAngleKeys = const [
    'Spine Forward Tilt',
    'Knee Flex',
    'Shoulder Turn',
    'Hip Turn',
    'X-Factor',
  ];

  // ─── 골프 스켈레톤 연결 인덱스 (GolfPosePainter와 동일) ───
  // 노란색: 수평 비교선
  static const _kYellowConnections = [
    [11, 12], // leftShoulder - rightShoulder
    [23, 24], // leftHip - rightHip
    [25, 26], // leftKnee - rightKnee
  ];
  // 파란색: 골격 연결선
  static const _kBlueConnections = [
    [11, 23], [12, 24], // torso
    [11, 13], [13, 15], [12, 14], [14, 16], // arms
    [23, 25], [25, 27], [27, 31], [27, 29], // left leg
    [24, 26], [26, 28], [28, 32], [28, 30], // right leg
  ];
  // 점을 그려야 할 랜드마크 인덱스
  static const _kDotIndices = {11, 12, 13, 14, 15, 16, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _pageController = PageController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final l10n = AppLocalizations.of(context)!;
    _diagnoses = _diagnosisService.diagnose(
      widget.analysisResult,
      l10n,
      isSideView: widget.isSideView,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  Map<String, String>? _getExerciseInfo(String issue) {
    final lowerIssue = issue.toLowerCase();
    if (lowerIssue.contains('x-factor')) return {'id': 'golf_ex', 'name': 'X-Factor 향상 운동'};
    if (lowerIssue.contains('shoulder') || lowerIssue.contains('어깨')) return {'id': 'thoracicmobility_ex', 'name': '어깨 회전(흉추 가동성) 운동'};
    if (lowerIssue.contains('hip') || lowerIssue.contains('골반')) return {'id': 'hipflexor_ex', 'name': '골반 회전 능력 향상 운동'};
    if (lowerIssue.contains('sway') || lowerIssue.contains('스웨이') || lowerIssue.contains('slide') || lowerIssue.contains('슬라이드')) return {'id': 'hadds_ex', 'name': '스웨이/슬라이드 교정'};
    if (lowerIssue.contains('posture') || lowerIssue.contains('척추') || lowerIssue.contains('spine') || lowerIssue.contains('숙임')) return {'id': 'thoracicmobility_ex', 'name': '척추 각도 유지 운동'};
    if (lowerIssue.contains('head') || lowerIssue.contains('머리')) return {'id': 'cervicalchinin_ex', 'name': '머리/경추 안정화 운동'};
    if (lowerIssue.contains('knee') || lowerIssue.contains('무릎')) return {'id': 'squat_ex', 'name': '하체/무릎 안정화 운동'};
    return null;
  }

  void _navigateToExercise(String categoryId, String categoryName) {
    final exercises = _exerciseDataService.getExercisesForPattern(categoryId);
    Navigator.push(context, MaterialPageRoute(builder: (context) => ExerciseListScreen(title: categoryName, exercises: exercises)));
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
      'KVA': l10n.kneeValgusAngle,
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
    if (key.endsWith('_LEFT')) return '$displayName (${l10n.left})';
    if (key.endsWith('_RIGHT')) return '$displayName (${l10n.right})';
    return displayName;
  }

  // 수평 비교 로직 (값 포맷팅)
  String _formatGolfAngleValue(String key, double? value, bool isSideView) {
    if (value == null) return '-';

    if (!isSideView && (
        key.contains('Level') ||
            key.contains('SSA') ||
            key.contains('HHA') ||
            key.contains('KKA') ||
            (key.contains('AAA') && !key.contains('Heel')) ||
            key.contains('FFA'))) {
      String comparisonText = "";
      if (value > 1.0) {
        comparisonText = " (R > L)";
      } else if (value < -1.0) {
        comparisonText = " (L > R)";
      }
      return '${value.abs().toStringAsFixed(1)}°$comparisonText';
    }

    return '${value.toStringAsFixed(1)}°';
  }

  Future<void> _saveToDevice(AppLocalizations l10n) async {
    if (_isProcessing) return;
    setState(() => _isProcessing = true);
    try {
      final pdfPath = await _generatePdf(l10n);
      final fileName = pdfPath.replaceAll('\\', '/').split('/').last;
      Directory? directory;
      if (Platform.isAndroid) {
        directory = Directory('/storage/emulated/0/Download');
        if (!await directory.exists()) {
          try { directory = await getDownloadsDirectory(); } catch(e) { directory = await getExternalStorageDirectory(); }
        }
      } else if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
        try { directory = await getDownloadsDirectory(); } catch (e) { directory = await getApplicationDocumentsDirectory(); }
      } else { directory = await getApplicationDocumentsDirectory(); }

      if (directory != null) {
        final savePath = '${directory.path}/$fileName';
        await File(pdfPath).copy(savePath);
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.pdfSaved(savePath)), duration: const Duration(seconds: 4)));
      } else { throw Exception("No directory found"); }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.pdfSaveFailed(e.toString()))));
    } finally { if (mounted) setState(() => _isProcessing = false); }
  }

  Future<void> _shareResult(AppLocalizations l10n) async {
    if (_isProcessing) return;
    setState(() => _isProcessing = true);
    try {
      final pdfPath = await _generatePdf(l10n);
      await Share.shareXFiles([XFile(pdfPath)], text: '${l10n.golfAnalysisReport} (${widget.patientName})');
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${l10n.pdfShareError}: $e')));
    } finally { if (mounted) setState(() => _isProcessing = false); }
  }

  // =====================================================================
  // PDF 생성
  // =====================================================================

  Future<String> _generatePdf(AppLocalizations l10n) async {
    final pdf = pw.Document();
    final fontData = await rootBundle.load("assets/fonts/NanumGothicRegular.ttf");
    final ttf = pw.Font.ttf(fontData);
    final theme = pw.ThemeData.withFont(base: ttf, bold: ttf, icons: ttf);

    final Map<GolfSwingPhase, pw.ImageProvider?> phaseImages = {};
    for (final phase in _phaseOrder) {
      final phaseResult = widget.analysisResult.phases[phase];
      if (phaseResult != null && phaseResult.imagePath != null && File(phaseResult.imagePath!).existsSync()) {
        final bytes = await File(phaseResult.imagePath!).readAsBytes();
        phaseImages[phase] = pw.MemoryImage(bytes);
      } else { phaseImages[phase] = null; }
    }

    pw.MemoryImage? backgroundImage;
    try {
      final ByteData imageBytes = await rootBundle.load('assets/images/logo.png');
      backgroundImage = pw.MemoryImage(imageBytes.buffer.asUint8List());
    } catch (e) { debugPrint('Failed to load background image: $e'); }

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
          return pw.Center(child: pw.Opacity(opacity: 0.1, child: pw.Image(backgroundImage, width: PdfPageFormat.a4.width * 0.7)));
        }
        return pw.SizedBox();
      },
    );

    pdf.addPage(
      pw.MultiPage(
        pageTheme: pageTheme,
        header: (pw.Context context) => _buildPdfHeader(context, theme, l10n, qrCodeImage),
        footer: (pw.Context context) => _buildPdfFooter(context, theme),
        build: (pw.Context context) {
          return [
            _buildPdfDiagnosisTable(l10n),
            pw.NewPage(),
            ..._buildPdfKeyFramesWidgets(phaseImages, l10n),
            pw.NewPage(),
            ..._buildPdfGraphsList(l10n),
          ];
        },
      ),
    );

    final tempDir = await getTemporaryDirectory();
    final fileName = 'Golf_${widget.patientName}_${DateFormat('yyyyMMdd_HHmm').format(DateTime.now())}.pdf';
    final file = File('${tempDir.path}${Platform.pathSeparator}$fileName');
    await file.writeAsBytes(await pdf.save());
    return file.path;
  }

  pw.Widget _buildPdfHeader(
      pw.Context context,
      pw.ThemeData theme,
      AppLocalizations l10n,
      pw.MemoryImage? qrCodeImage,
      ) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 2.0),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.stretch,
        children: [
          pw.Stack(
            alignment: pw.Alignment.center,
            children: [
              if (qrCodeImage != null)
                pw.Align(
                  alignment: pw.Alignment.centerLeft,
                  child: pw.Container(
                    width: 40,
                    height: 40,
                    child: pw.Image(qrCodeImage),
                  ),
                ),
              pw.Align(
                alignment: pw.Alignment.center,
                child: pw.Text(
                  l10n.golfAnalysisReport,
                  style: pw.Theme.of(context).header1.copyWith(fontSize: 20),
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 15),
          pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.Text(
              '${l10n.nameLabel}: ${widget.patientName} (${widget.patientSex})',
              style: pw.Theme.of(context).header3.copyWith(fontSize: 12),
            ),
          ),
          pw.SizedBox(height: 5),
          pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.Text(
              '${l10n.analysisDate}: ${DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now())}',
              style: pw.Theme.of(context).defaultTextStyle.copyWith(
                fontSize: 10,
                color: PdfColors.grey700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _buildPdfFooter(pw.Context context, pw.ThemeData theme) {
    return pw.Container(alignment: pw.Alignment.centerRight, child: pw.Text('Page ${context.pageNumber} of ${context.pagesCount}', style: pw.Theme.of(context).defaultTextStyle.copyWith(fontSize: 9, color: PdfColors.grey600)));
  }

  pw.Widget _buildPdfDiagnosisTable(AppLocalizations l10n) {
    final headers = [l10n.phase, l10n.diagnosis, l10n.measurementValue, l10n.normalRange, l10n.description];
    final data = _diagnoses.map((d) => [d.phase.name, d.issue, d.measuredValue, d.normalRange, d.description]).toList();

    return pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
      _buildCustomHeader(
        l10n.summaryDiagnosis,
        gapTextToLine: 0,
        gapLineToContent: 0,
        marginTop: 0,
      ),
      pw.Table.fromTextArray(
        headers: headers,
        data: data,
        headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9, color: PdfColors.white),
        headerDecoration: const pw.BoxDecoration(color: PdfColors.blueGrey),
        cellStyle: const pw.TextStyle(fontSize: 8),
        columnWidths: {0: const pw.FlexColumnWidth(1.2), 1: const pw.FlexColumnWidth(1.5), 2: const pw.FlexColumnWidth(1.0), 3: const pw.FlexColumnWidth(1.2), 4: const pw.FlexColumnWidth(3.0)},
      ),
    ]);
  }

  List<pw.Widget> _buildPdfKeyFramesWidgets(Map<GolfSwingPhase, pw.ImageProvider?> phaseImages, AppLocalizations l10n) {
    final List<pw.Widget> widgets = [];
    widgets.add(
        _buildCustomHeader(
          l10n.keyFramesTitle,
          gapTextToLine: 0,
          gapLineToContent: 0,
          marginTop: 0,
        )
    );
    const double spacing = 20.0;
    final double pageAvailableWidth = PdfPageFormat.a4.availableWidth;
    final double cardWidth = (pageAvailableWidth - spacing) / 2;

    for (int i = 0; i < _phaseOrder.length; i += 2) {
      final phase1 = _phaseOrder[i];
      final phase2 = (i + 1 < _phaseOrder.length) ? _phaseOrder[i + 1] : null;
      final widget1 = _buildPhaseWidgetIfAvailable(phase1, phaseImages, cardWidth, l10n);
      final widget2 = (phase2 != null) ? _buildPhaseWidgetIfAvailable(phase2, phaseImages, cardWidth, l10n) : null;

      if (widget1 != null || widget2 != null) {
        widgets.add(pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween, crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          widget1 ?? pw.SizedBox(width: cardWidth),
          widget2 ?? pw.SizedBox(width: cardWidth),
        ]));
        if (i + 2 < _phaseOrder.length) widgets.add(pw.NewPage());
      }
    }
    return widgets;
  }

  pw.Widget? _buildPhaseWidgetIfAvailable(GolfSwingPhase phase, Map<GolfSwingPhase, pw.ImageProvider?> phaseImages, double width, AppLocalizations l10n) {
    final phaseResult = widget.analysisResult.phases[phase];
    final image = phaseImages[phase];
    if (phaseResult == null) return null;
    return pw.Container(width: width, child: _buildPdfPhaseCard(phase, image, phaseResult, l10n, width));
  }

  // ─── PDF 스윙 단계 카드 (이미지 위에 스켈레톤 오버레이 포함) ───
  pw.Widget _buildPdfPhaseCard(GolfSwingPhase phase, pw.ImageProvider? image, GolfPhaseResult result, AppLocalizations l10n, double cardWidth) {
    final Set<String> excludedKeys = {'Hip Rotation', 'Shoulder Rotation'};
    if (widget.isSideView) excludedKeys.addAll({'AAA(ear)', 'EEA(elbow)', 'WWA', 'SSA', 'HHA', 'KKA', 'FFA'});

    final tableData = result.angles.entries
        .where((e) => e.value != null && !excludedKeys.contains(e.key))
        .map((e) => [
      _getAngleDisplayName(e.key, l10n),
      _formatGolfAngleValue(e.key, e.value, widget.isSideView)
    ]).toList();

    final double fontSize = widget.isSideView ? 6.0 : 7.0;

    // 랜드마크가 있으면 PDF 스켈레톤 오버레이 추가
    final landmarks = result.landmarks;
    final double imgW = result.imageWidth ?? 480;
    final double imgH = result.imageHeight ?? 360;
    final bool hasLandmarks = landmarks != null && landmarks.isNotEmpty;

    // ─── 높이 비교 텍스트 오버레이 위젯 빌드 ───
    const double imgContainerHeight = 150.0;
    final double imgContainerWidth = cardWidth - 2; // border 제외
    final List<pw.Widget> heightTextOverlays = [];
    if (hasLandmarks) {
      final sX = imgContainerWidth / imgW;
      final sY = imgContainerHeight / imgH;
      final String heightLabel = l10n.heightLabel;
      // 어깨(11,12) / 골반(23,24) / 무릎(25,26) 높이 비교
      final compPairs = [[11, 12], [23, 24], [25, 26]];
      for (final pair in compPairs) {
        final left = landmarks[pair[0]];
        final right = landmarks[pair[1]];
        if (left != null && right != null) {
          final diff = left.dy - right.dy; // 양수 → right가 높음
          if (diff.abs() > 1.0) {
            final compText = diff > 0
                ? '$heightLabel : R > L'
                : '$heightLabel : L > R';
            final cx = (left.dx + right.dx) / 2 * sX;
            final cy = (left.dy + right.dy) / 2 * sY;
            heightTextOverlays.add(
              pw.Positioned(
                left: max(0.0, cx - 25),
                top: cy + 3,
                child: pw.Container(
                  padding: const pw.EdgeInsets.symmetric(horizontal: 3, vertical: 1),
                  decoration: pw.BoxDecoration(
                    color: PdfColor.fromInt(0x99000000),
                    borderRadius: const pw.BorderRadius.all(pw.Radius.circular(2)),
                  ),
                  child: pw.Text(
                    compText,
                    style: const pw.TextStyle(color: PdfColors.white, fontSize: 5),
                  ),
                ),
              ),
            );
          }
        }
      }
    }

    return pw.Container(
      decoration: pw.BoxDecoration(border: pw.Border.all(color: PdfColors.grey300, width: 1), borderRadius: pw.BorderRadius.circular(4)),
      child: pw.Column(children: [
        pw.Container(padding: const pw.EdgeInsets.all(4), child: pw.Text("${phase.index + 1}. ${phase.name.toUpperCase()}", style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10))),

        // 이미지 영역 + 스켈레톤 오버레이 + 높이비교 텍스트
        pw.Container(
          height: 150,
          color: PdfColors.black,
          child: image != null
              ? pw.Stack(
                  children: [
                    pw.Positioned.fill(
                      child: pw.CustomPaint(
                        child: pw.Image(image, fit: pw.BoxFit.fill),
                        foregroundPainter: hasLandmarks
                            ? (PdfGraphics canvas, PdfPoint size) {
                                _drawGolfPdfSkeleton(canvas, size, landmarks, imgW, imgH);
                              }
                            : null,
                      ),
                    ),
                    ...heightTextOverlays,
                  ],
                )
              : pw.Center(child: pw.Text(l10n.noImage, style: const pw.TextStyle(color: PdfColors.white))),
        ),

        // 테이블 영역
        pw.Container(
            padding: const pw.EdgeInsets.all(4),
            child: pw.Table.fromTextArray(
                headers: [l10n.measurementItem, l10n.measuredAngle],
                data: tableData,
                headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: fontSize, color: PdfColors.white),
                headerDecoration: const pw.BoxDecoration(color: PdfColors.blueGrey),
                cellStyle: pw.TextStyle(fontSize: fontSize),
                cellAlignment: pw.Alignment.centerLeft,
                cellAlignments: { 1: pw.Alignment.centerRight }
            )
        ),
      ]),
    );
  }

  // ─── PDF 골프 스켈레톤 그리기 (GolfPosePainter와 동일) ───
  void _drawGolfPdfSkeleton(
    PdfGraphics canvas,
    PdfPoint size,
    Map<int, Offset> landmarks,
    double imgW,
    double imgH,
  ) {
    final double w = size.x;
    final double h = size.y;
    final double scaleX = w / imgW;
    final double scaleY = h / imgH;

    // Flutter Offset → PDF 좌표 변환 (Y축 반전)
    PdfPoint toPdf(Offset o) => PdfPoint(o.dx * scaleX, h - o.dy * scaleY);
    PdfPoint? getScaled(int index) {
      final pt = landmarks[index];
      if (pt == null) return null;
      return toPdf(pt);
    }

    final double lineWidth = max(1.0, w / 150);
    final double dotRadius = max(2.0, w / 100);

    // 1. 노란색 수평선 (어깨, 골반, 무릎)
    canvas.setStrokeColor(PdfColors.yellow);
    canvas.setLineWidth(lineWidth);
    for (final conn in _kYellowConnections) {
      final p1 = getScaled(conn[0]);
      final p2 = getScaled(conn[1]);
      if (p1 != null && p2 != null) {
        canvas.drawLine(p1.x, p1.y, p2.x, p2.y);
        canvas.strokePath();
      }
    }

    // 2. 파란색 골격선
    canvas.setStrokeColor(PdfColors.blue);
    canvas.setLineWidth(lineWidth);
    for (final conn in _kBlueConnections) {
      final p1 = getScaled(conn[0]);
      final p2 = getScaled(conn[1]);
      if (p1 != null && p2 != null) {
        canvas.drawLine(p1.x, p1.y, p2.x, p2.y);
        canvas.strokePath();
      }
    }

    // 3. 녹색 몸통 중앙선
    final ls = getScaled(11);
    final rs = getScaled(12);
    final lh = getScaled(23);
    final rh = getScaled(24);
    if (ls != null && rs != null && lh != null && rh != null) {
      final sMid = PdfPoint((ls.x + rs.x) / 2, (ls.y + rs.y) / 2);
      final hMid = PdfPoint((lh.x + rh.x) / 2, (lh.y + rh.y) / 2);
      canvas.setStrokeColor(PdfColors.green);
      canvas.setLineWidth(lineWidth);
      canvas.drawLine(sMid.x, sMid.y, hMid.x, hMid.y);
      canvas.strokePath();
    }

    // 4. 흰색 수직선 (발끝, 어깨 기준 수직선) — GolfPosePainter와 동일
    // leftFootIndex=31, rightFootIndex=32, leftShoulder=11, rightShoulder=12
    canvas.setStrokeColor(PdfColors.white);
    canvas.setLineWidth(max(0.5, lineWidth * 0.3));
    for (final idx in [31, 32, 11, 12]) {
      final pt = landmarks[idx];
      if (pt != null) {
        final x = pt.dx * scaleX;
        canvas.drawLine(x, 0, x, h);
        canvas.strokePath();
      }
    }

    // 5. 빨간 점
    canvas.setFillColor(PdfColors.red);
    for (final idx in _kDotIndices) {
      final pt = getScaled(idx);
      if (pt != null) {
        canvas.drawEllipse(pt.x, pt.y, dotRadius, dotRadius);
        canvas.fillPath();
      }
    }
  }

  List<pw.Widget> _buildPdfGraphsList(AppLocalizations l10n) {
    final List<pw.Widget> widgets = [];
    widgets.add(
        _buildCustomHeader(
            l10n.swingGraphsTitle,
            gapTextToLine: 5,
            gapLineToContent: 10
        )
    );
    for (final angleKey in _graphAngleKeys) {
      if (angleKey == 'Shoulder Turn' || angleKey == 'X-Factor') widgets.add(pw.NewPage());
      widgets.add(_buildPdfChart(angleKey, l10n));
    }
    return widgets;
  }

  pw.Widget _buildPdfChart(String angleKey, AppLocalizations l10n) {
    final List<_PdfPoint> spots = [];
    for (int i = 0; i < _phaseOrder.length; i++) {
      final phase = _phaseOrder[i];
      final angle = widget.analysisResult.phases[phase]?.angles[angleKey];
      if (angleKey == 'Hip Turn' || angleKey == 'Shoulder Turn' || angleKey == 'X-Factor') {
        spots.add(_PdfPoint(i.toDouble(), angle ?? 0.0));
      } else if (angle != null) {
        spots.add(_PdfPoint(i.toDouble(), angle));
      }
    }
    if (spots.isEmpty) return pw.SizedBox();
    final values = spots.map((s) => s.y).toList();
    double minYValue = values.reduce(min);
    double maxYValue = values.reduce(max);
    if (minYValue == maxYValue) { minYValue -= 10; maxYValue += 10; } else { minYValue = (minYValue / 10).floor() * 10.0 - 10; maxYValue = (maxYValue / 10).ceil() * 10.0 + 10; }
    final horizontalInterval = ((maxYValue - minYValue) / 4).ceilToDouble();

    return pw.Container(margin: const pw.EdgeInsets.only(bottom: 20), child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
      pw.Text(_getAngleDisplayName(angleKey, l10n), style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 14)),
      pw.SizedBox(height: 10),
      pw.Container(height: 200, child: pw.Chart(grid: pw.CartesianGrid(xAxis: pw.FixedAxis(List.generate(_phaseOrder.length, (i) => i.toDouble()), divisions: true, format: (v) { final index = v.toInt(); if (index < 0 || index >= _phaseOrder.length) return ''; String text = _phaseOrder[index].name; if(text == "followThrough") text = "Follow\nThrough"; if(text == "takeaway") text = "Take\nAway"; if(text == "backswing") text = "Back\nSwing"; if(text == "downswing") text = "Down\nSwing"; return text; }, textStyle: const pw.TextStyle(fontSize: 8)), yAxis: pw.FixedAxis([minYValue, minYValue + horizontalInterval, minYValue + horizontalInterval*2, minYValue + horizontalInterval*3, maxYValue], divisions: true, format: (v) => v.toStringAsFixed(0), textStyle: const pw.TextStyle(fontSize: 8))), datasets: [pw.LineDataSet<_PdfPoint>(data: spots, color: PdfColors.purple, lineWidth: 2)])),
    ]));
  }

  // =====================================================================
  // UI 빌드
  // =====================================================================

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    String genderDisplay = (widget.patientSex == 'Male' || widget.patientSex == '남성') ? l10n.male : l10n.female;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('${widget.patientName} ($genderDisplay) - ${l10n.golfAnalysis}'),
        actions: [
          IconButton(icon: const Icon(Icons.download), onPressed: _isProcessing ? null : () => _saveToDevice(l10n), tooltip: l10n.saveToDevice),
          IconButton(icon: const Icon(Icons.share), onPressed: _isProcessing ? null : () => _shareResult(l10n), tooltip: l10n.shareResult),
        ],
        bottom: TabBar(controller: _tabController, tabs: [Tab(icon: const Icon(Icons.assessment), text: l10n.summaryTab), Tab(icon: const Icon(Icons.camera), text: l10n.keyFramesTab), Tab(icon: const Icon(Icons.show_chart), text: l10n.graphsTab)]),
      ),
      body: Stack(children: [
        SafeArea(top: false, bottom: true, child: TabBarView(controller: _tabController, children: [SingleChildScrollView(child: _buildSummaryTab(l10n)), _buildPhasesTab(l10n), _buildGraphsTab(l10n)])),
        if (_isProcessing) Container(color: Colors.black.withOpacity(0.5), child: Center(child: Container(padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16), decoration: BoxDecoration(color: Colors.black.withOpacity(0.8), borderRadius: BorderRadius.circular(12)), child: Column(mainAxisSize: MainAxisSize.min, children: [const CircularProgressIndicator(color: Colors.white), const SizedBox(height: 16), Text(l10n.pdfGeneratingMessage, style: const TextStyle(color: Colors.white, fontSize: 16))])))),
      ]),
    );
  }

  Widget _buildSummaryTab(AppLocalizations l10n) {
    final List<Widget> diagnosisWidgets = _diagnoses.map((diagnosis) {
      final exerciseInfo = _getExerciseInfo(diagnosis.issue);
      return Card(
        elevation: 2, margin: const EdgeInsets.only(bottom: 12.0, left: 16.0, right: 16.0),
        child: Padding(padding: const EdgeInsets.all(12.0), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(diagnosis.issue, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.red[700], fontWeight: FontWeight.bold)),
          const Divider(),
          _buildInfoRow("${l10n.phase}:", diagnosis.phase.name),
          _buildInfoRow("${l10n.measurementValue}:", diagnosis.measuredValue),
          _buildInfoRow("${l10n.normalRange}:", diagnosis.normalRange),
          const SizedBox(height: 8),
          Text(diagnosis.description, style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.4)),
          if (!Platform.isWindows && exerciseInfo != null) ...[const SizedBox(height: 16), SizedBox(width: double.infinity, child: ElevatedButton.icon(onPressed: () => _navigateToExercise(exerciseInfo['id']!, exerciseInfo['name']!), icon: const Icon(Icons.fitness_center, size: 18), label: Text(l10n.viewRecommendedExercise, style: const TextStyle(fontWeight: FontWeight.bold)), style: ElevatedButton.styleFrom(backgroundColor: Colors.green[700], foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)))))],
        ])),
      );
    }).toList();

    return Padding(padding: const EdgeInsets.only(top: 16.0, bottom: 16.0), child: Column(children: [if (_diagnoses.isEmpty) Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [const Icon(Icons.check_circle_outline, color: Colors.green, size: 80), const SizedBox(height: 16), Text("Excellent Swing!", style: Theme.of(context).textTheme.headlineMedium), Text(l10n.normalGaitMessage)])) else ...diagnosisWidgets]));
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(padding: const EdgeInsets.symmetric(vertical: 2.0), child: Row(children: [Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black54)), const SizedBox(width: 8), Expanded(child: Text(value, style: const TextStyle(color: Colors.black87)))]));
  }

  // ─── 키프레임 탭: 좌/우 네비게이션 + 페이지 인디케이터 ───
  Widget _buildPhasesTab(AppLocalizations l10n) {
    return Stack(
      children: [
        // 페이지뷰 (스와이프 지원)
        PageView.builder(
          controller: _pageController,
          itemCount: _phaseOrder.length,
          onPageChanged: (index) {
            setState(() => _currentPhaseIndex = index);
          },
          itemBuilder: (context, index) {
            final phase = _phaseOrder[index];
            final phaseResult = widget.analysisResult.phases[phase];
            if (phaseResult == null) return Center(child: Text("${phase.name} ${l10n.dataNotFound}"));
            return _buildPhaseDetailPage(phase, phaseResult, l10n);
          },
        ),
        // ◀ 왼쪽 화살표
        if (_currentPhaseIndex > 0)
          Positioned(
            left: 4,
            top: 0,
            bottom: 0,
            child: Center(
              child: Material(
                color: Colors.black54,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () {
                    _pageController.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Icon(Icons.chevron_left, size: 32, color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
        // ▶ 오른쪽 화살표
        if (_currentPhaseIndex < _phaseOrder.length - 1)
          Positioned(
            right: 4,
            top: 0,
            bottom: 0,
            child: Center(
              child: Material(
                color: Colors.black54,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Icon(Icons.chevron_right, size: 32, color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
        // 페이지 인디케이터 (하단)
        Positioned(
          bottom: 8,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${_currentPhaseIndex + 1} / ${_phaseOrder.length}  —  ${_phaseOrder[_currentPhaseIndex].name.toUpperCase()}',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ─── 단계별 상세 페이지 (이미지 위 스켈레톤 오버레이 포함) ───
  Widget _buildPhaseDetailPage(GolfSwingPhase phase, GolfPhaseResult phaseResult, AppLocalizations l10n) {
    final Set<String> excludedKeys = {'Hip Rotation', 'Shoulder Rotation'};
    if (widget.isSideView) excludedKeys.addAll({'AAA(ear)', 'EEA(elbow)', 'WWA', 'SSA', 'HHA', 'KKA', 'FFA'});

    final tableRows = phaseResult.angles.entries
        .where((e) => e.value != null && !excludedKeys.contains(e.key))
        .map((e) => DataRow(cells: [
      DataCell(Text(_getAngleDisplayName(e.key, l10n), style: const TextStyle(fontSize: 12))),
      DataCell(Text(_formatGolfAngleValue(e.key, e.value, widget.isSideView), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
    ]))
        .toList();

    final bool imageExists = phaseResult.imagePath != null && File(phaseResult.imagePath!).existsSync();
    final double imgW = phaseResult.imageWidth ?? 480;
    final double imgH = phaseResult.imageHeight ?? 360;
    final bool hasLandmarks = phaseResult.landmarks != null && phaseResult.landmarks!.isNotEmpty;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(
          "${phase.index + 1}. ${phase.name.toUpperCase()}",
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),

        // ─── 이미지 + 스켈레톤 오버레이 ───
        Container(
          height: 400,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade400),
            color: Colors.black,
          ),
          child: imageExists
              ? FittedBox(
                  fit: BoxFit.contain,
                  child: SizedBox(
                    width: imgW,
                    height: imgH,
                    child: Stack(
                      children: [
                        Image.file(
                          File(phaseResult.imagePath!),
                          width: imgW,
                          height: imgH,
                          fit: BoxFit.fill,
                        ),
                        if (hasLandmarks)
                          CustomPaint(
                            size: Size(imgW, imgH),
                            painter: GolfPosePainter(
                              pose: null,
                              imageSize: Size(imgW, imgH),
                              l10n: l10n,
                              correctedLandmarks: phaseResult.landmarks,
                            ),
                          ),
                      ],
                    ),
                  ),
                )
              : Center(child: Text(l10n.noImage, style: const TextStyle(color: Colors.white))),
        ),

        const SizedBox(height: 16),
        Text(l10n.majorAngleMeasurements, style: Theme.of(context).textTheme.titleLarge),
        const Divider(),
        SizedBox(
          width: double.infinity,
          child: DataTable(
            columns: [DataColumn(label: Text(l10n.measurementItem)), DataColumn(label: Text(l10n.measuredAngle), numeric: true)],
            rows: tableRows,
            headingRowHeight: 40,
            dataRowMinHeight: 35,
            dataRowMaxHeight: 35,
            columnSpacing: 20,
            horizontalMargin: 12,
          ),
        ),
      ]),
    );
  }

  Widget _buildGraphsTab(AppLocalizations l10n) {
    return ListView.builder(padding: const EdgeInsets.all(16.0), itemCount: _graphAngleKeys.length, itemBuilder: (context, index) { final angleKey = _graphAngleKeys[index]; return _buildAngleChart(angleKey, l10n); });
  }

  Widget _buildAngleChart(String angleKey, AppLocalizations l10n) {
    final List<FlSpot> spots = [];
    for (int i = 0; i < _phaseOrder.length; i++) {
      final phase = _phaseOrder[i];
      final angle = widget.analysisResult.phases[phase]?.angles[angleKey];
      if (angleKey == 'Hip Turn' || angleKey == 'Shoulder Turn' || angleKey == 'X-Factor') {
        spots.add(FlSpot(i.toDouble(), angle ?? 0.0));
      } else if (angle != null) {
        spots.add(FlSpot(i.toDouble(), angle));
      }
    }
    if (spots.isEmpty) return const SizedBox.shrink();
    final values = spots.map((s) => s.y).toList();
    double minYValue = values.reduce(min);
    double maxYValue = values.reduce(max);
    if (minYValue == maxYValue) { minYValue -= 10; maxYValue += 10; } else { minYValue = (minYValue / 10).floor() * 10.0 - 10; maxYValue = (maxYValue / 10).ceil() * 10.0 + 10; }
    double horizontalInterval = ((maxYValue - minYValue) / 4).ceilToDouble();
    if (horizontalInterval <= 0) horizontalInterval = 1;

    return Card(
      elevation: 2, margin: const EdgeInsets.only(bottom: 20.0),
      child: Padding(padding: const EdgeInsets.fromLTRB(16, 16, 16, 12), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(_getAngleDisplayName(angleKey, l10n), style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        AspectRatio(aspectRatio: 1.7, child: LineChart(LineChartData(titlesData: FlTitlesData(bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 32, interval: 1, getTitlesWidget: (value, meta) { final index = value.toInt(); if (index < 0 || index >= _phaseOrder.length) return const SizedBox.shrink(); String text = _phaseOrder[index].name; if(text == "followThrough") text = "Follow\nThrough"; if(text == "takeaway") text = "Take\nAway"; if(text == "backswing") text = "Back\nSwing"; if(text == "downswing") text = "Down\nSwing"; return SideTitleWidget(meta: meta, space: 4, child: Text(text, style: const TextStyle(fontSize: 8, fontWeight: FontWeight.w500))); })), leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40, interval: horizontalInterval, getTitlesWidget: (value, meta) { if (value == minYValue || value == maxYValue) return const SizedBox.shrink(); return Padding(padding: const EdgeInsets.only(right: 4.0), child: Text(value.toStringAsFixed(0), style: const TextStyle(fontSize: 10), textAlign: TextAlign.right)); })), topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)), rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false))), minY: minYValue, maxY: maxYValue, lineBarsData: [LineChartBarData(spots: spots, isCurved: true, color: Colors.deepPurple, barWidth: 4, dotData: const FlDotData(show: true), belowBarData: BarAreaData(show: true, color: Colors.deepPurple.withOpacity(0.2)))], gridData: FlGridData(show: true, drawVerticalLine: true, verticalInterval: 1, drawHorizontalLine: true, horizontalInterval: horizontalInterval), borderData: FlBorderData(show: true, border: Border.all(color: Colors.grey.shade300))))),
      ])),
    );
  }

  pw.Widget _buildCustomHeader(String text, {double fontSize = 18, double gapTextToLine = 5, double gapLineToContent = 10, double marginTop = 20}) {
    return pw.Container(
      margin: pw.EdgeInsets.only(top: marginTop),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            text,
            style: pw.TextStyle(fontSize: fontSize, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: gapTextToLine),
          pw.Divider(color: PdfColors.grey, thickness: 1.0),
          pw.SizedBox(height: gapLineToContent),
        ],
      ),
    );
  }
}
