// lib/screens/gait_result_screen.dart
import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hpe/models/gait_analysis_result.dart';
import 'package:hpe/models/gait_summary.dart';
import 'package:hpe/models/movement_analysis_result.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/services/ml_kit_service.dart';
import 'package:hpe/widgets/gait_pose_painter.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:math';
import 'dart:ui' as ui;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class _PdfPoint extends pw.PointChartValue {
  _PdfPoint(double x, double y) : super(x, y);
}

/// 보행 분석 결과를 보여주는 네이티브 Flutter 화면
class GaitResultScreen extends StatefulWidget {
  final MovementAnalysisResult analysisResult;
  final String patientName;
  final String patientSex;
  final AnalysisViewType? viewType;

  const GaitResultScreen({
    super.key,
    required this.analysisResult,
    required this.patientName,
    required this.patientSex,
    this.viewType,
  });

  @override
  State<GaitResultScreen> createState() => _GaitResultScreenState();
}

class _GaitResultScreenState extends State<GaitResultScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final PageController _phasePageController = PageController();
  int _currentPhaseIndex = 0;

  bool _isProcessing = false;

  late final GaitSummary _summary;
  late final List<GaitCycleResult> _cycles;
  List<Map<String, String>> _diagnoses = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _summary = widget.analysisResult.gaitSummary!;
    _cycles = widget.analysisResult.gaitCycles ?? [];
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final l10n = AppLocalizations.of(context)!;
    _diagnoses = _generateDiagnoses(_summary, l10n);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _phasePageController.dispose();
    super.dispose();
  }

  String _getLocalizedGender(AppLocalizations l10n, String genderKey) {
    if (genderKey.toLowerCase() == 'male' || genderKey == '남성') {
      return l10n.male;
    } else if (genderKey.toLowerCase() == 'female' || genderKey == '여성') {
      return l10n.female;
    }
    return genderKey;
  }

  List<Map<String, String>> _generateDiagnoses(GaitSummary summary, AppLocalizations l10n) {
    final List<Map<String, String>> diags = [];
    const normalSpeed = 1.37;
    const normalStepRate = 110.0;
    const normalStepLength = 72.0;
    const normalStepWidth = 9.0;
    const normalStrideTime = 1.0;

    void addDiag(String title, String desc) {
      diags.add({'title': title, 'desc': desc});
    }

    if (summary.avgWalkingSpeedMps < normalSpeed * 0.7) {
      addDiag(l10n.antalgicGaitTitle, l10n.antalgicGaitDesc(normalSpeed.toStringAsFixed(2)));
    }
    if (summary.avgStrideTimeSec > normalStrideTime * 1.3 && summary.avgWalkingSpeedMps < normalSpeed * 0.6) {
      addDiag(l10n.spasticGaitTitle, l10n.spasticGaitDesc);
    }
    if (summary.avgStepWidthCm > normalStepWidth * 2) {
      addDiag(l10n.ataxicGaitTitle, l10n.ataxicGaitDesc(normalStepWidth.toStringAsFixed(1)));
    }
    if (summary.avgStepLengthCm < normalStepLength * 0.5 && summary.avgStepRateStepsPerMin > normalStepRate * 1.2) {
      addDiag(l10n.parkinsonianGaitTitle, l10n.parkinsonianGaitDesc);
    }
    if (summary.avgStrideTimeSec > normalStrideTime * 1.25 && summary.avgWalkingSpeedMps < normalSpeed * 0.75) {
      addDiag(l10n.steppageGaitTitle, l10n.steppageGaitDesc);
    }
    if (summary.avgStepWidthCm > normalStepWidth * 1.8 && summary.avgStepRateStepsPerMin < normalStepRate * 0.8) {
      addDiag(l10n.myopathicGaitTitle, l10n.myopathicGaitDesc);
    }
    return diags;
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
      'FA': l10n.footProgression,
      // 척추/자세 각도
      'CVA': l10n.cvaName,
      'CMA': l10n.cmaName,
      'CLA': l10n.claName,
      'TKA': l10n.tkaName,
      'LLA': l10n.llaName,
      'PTA': l10n.ptaName,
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
    };
    final baseKey = key.replaceAll(RegExp(r'_((LEFT)|(RIGHT))$'), '');
    final displayName = names[baseKey] ?? key;

    if (key.endsWith('_LEFT')) return '$displayName (${l10n.left})';
    if (key.endsWith('_RIGHT')) return '$displayName (${l10n.right})';

    return displayName;
  }

  String _formatGaitAngleValue(AppLocalizations l10n, String key, double? value) {
    if (value == null) return '-';
    if (key.contains('Level') ||
        key.contains('SSA') ||
        key.contains('HHA') ||
        key.contains('KKA') ||
        (key.contains('AAA') && !key.contains('Heel')) ||
        key.contains('FFA')) {

      String comparisonText = "";
      if (value > 1.0) {
        comparisonText = " (R > L)";
      } else if (value < -1.0) {
        comparisonText = " (L > R)";
      }
      return '${value.abs().toStringAsFixed(1)}°$comparisonText';
    }
    if (key.contains('AHA')) {
      if (value == 1.0) return 'Outside';
      if (value == -1.0) return 'Inside';
      return 'Neutral';
    }
    return '${value.toStringAsFixed(1)}°';
  }

  // [기능] PDF 기기 저장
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
              action: SnackBarAction(label: 'OK', onPressed: () {}),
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
      final pdfPath = await _generatePdf(l10n);
      await Share.shareXFiles(
        [XFile(pdfPath)],
        text: '${l10n.gaitAnalysisReport} (${widget.patientName})',
      );
    } catch (e) {
      debugPrint("Error sharing PDF result: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${l10n.pdfShareError}: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  Future<String> _generatePdf(AppLocalizations l10n) async {
    final pdf = pw.Document();
    final fontData = await rootBundle.load("assets/fonts/NanumGothicRegular.ttf");
    final ttf = pw.Font.ttf(fontData);
    final theme = pw.ThemeData.withFont(base: ttf, bold: ttf, icons: ttf);

    final Map<String, pw.ImageProvider?> phaseImages = {};
    for (final cycle in _cycles) {
      for (final phaseEntry in cycle.phases.entries) {
        final key = "${cycle.foot}_${phaseEntry.key.name}";
        final phaseResult = phaseEntry.value;
        if (phaseResult.imagePath != null && File(phaseResult.imagePath!).existsSync()) {
          final bytes = await File(phaseResult.imagePath!).readAsBytes();
          phaseImages[key] = pw.MemoryImage(bytes);
        } else {
          phaseImages[key] = null;
        }
      }
    }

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
        header: (pw.Context context) => _buildPdfHeader(context, theme, l10n, qrCodeImage),
        footer: (pw.Context context) => _buildPdfFooter(context, theme),
        build: (pw.Context context) {
          return [
            ..._buildPdfDiagnosisWidgets(l10n),
            pw.NewPage(),
            ..._buildPdfKeyFramesWidgets(phaseImages, l10n),
            pw.NewPage(),
            ..._buildPdfGraphsList(l10n),
          ];
        },
      ),
    );

    final tempDir = await getTemporaryDirectory();
    final fileName = 'Gait_${widget.patientName}_${DateFormat('yyyyMMdd_HHmm').format(DateTime.now())}.pdf';
    final file = File('${tempDir.path}${Platform.pathSeparator}$fileName');
    await file.writeAsBytes(await pdf.save());

    return file.path;
  }

  // [Modified] _buildPdfHeader 수정: QR 코드 배치 및 레이아웃 조정
  pw.Widget _buildPdfHeader(
      pw.Context context,
      pw.ThemeData theme,
      AppLocalizations l10n,
      pw.MemoryImage? qrCodeImage, // [New Added] 파라미터 추가
      ) {
    final genderDisplay = _getLocalizedGender(l10n, widget.patientSex);
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 10.0),
      child: pw.Column(
        children: [
          // 1. 상단 영역: QR코드(좌측) + 타이틀(중앙)
          pw.Stack(
            alignment: pw.Alignment.center,
            children: [
              // QR 코드 (좌측 배치)
              if (qrCodeImage != null)
                pw.Align(
                  alignment: pw.Alignment.centerLeft,
                  child: pw.Container(
                    width: 40,
                    height: 40,
                    child: pw.Image(qrCodeImage),
                  ),
                ),

              // 리포트 제목 (중앙 배치)
              pw.Align(
                alignment: pw.Alignment.center,
                child: pw.Text(
                  l10n.gaitAnalysisReport,
                  style: pw.Theme.of(context).header1,
                ),
              ),
            ],
          ),

          pw.SizedBox(height: 8),

          // 2. 이름 정보 (우측 정렬)
          pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.Text(
              '${l10n.nameLabel}: ${widget.patientName} ($genderDisplay)',
              style: pw.Theme.of(context).header3,
            ),
          ),

          // [New Added] 이름과 날짜 사이 간격 추가
          pw.SizedBox(height: 5),

          // 3. 날짜 정보 (우측 정렬)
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
      child: pw.Text('Page ${context.pageNumber} of ${context.pagesCount}', style: pw.Theme.of(context).defaultTextStyle.copyWith(fontSize: 9, color: PdfColors.grey600)),
    );
  }

  List<pw.Widget> _buildPdfDiagnosisWidgets(AppLocalizations l10n) {
    final List<pw.Widget> widgets = [];
    //widgets.add(pw.Header(level: 1, text: l10n.gaitSummaryTitle));
    //final summaryData = [
     // _buildInfoRowPdf(l10n.totalStrides, '${_summary.totalStrides}'),
     //  _buildInfoRowPdf(l10n.totalSteps, '${_summary.totalSteps}'),
     //  _buildInfoRowPdf(l10n.avgStrideLength, '${_summary.avgStrideLengthCm.toStringAsFixed(1)} cm'),
     //  _buildInfoRowPdf(l10n.avgStepLength, '${_summary.avgStepLengthCm.toStringAsFixed(1)} cm'),
     //  _buildInfoRowPdf(l10n.avgStepWidth, '${_summary.avgStepWidthCm.toStringAsFixed(1)} cm'),
     //   _buildInfoRowPdf(l10n.avgCadence, '${_summary.avgStepRateStepsPerMin.toStringAsFixed(1)} steps/min'),
     //   _buildInfoRowPdf(l10n.avgStrideTime, '${_summary.avgStrideTimeSec.toStringAsFixed(2)} s'),
     //   _buildInfoRowPdf(l10n.avgStepTime, '${_summary.avgStepTimeSec.toStringAsFixed(2)} s'),
     //   _buildInfoRowPdf(l10n.avgWalkingSpeed, '${_summary.avgWalkingSpeedMps.toStringAsFixed(2)} m/s'),];
     // widgets.add(pw.Table(border: pw.TableBorder.all(color: PdfColors.grey300, width: 1),columnWidths: {0: const pw.FlexColumnWidth(2), 1: const pw.FlexColumnWidth(1)}, children: summaryData,));
     // widgets.add(pw.SizedBox(height: 20));

    widgets.add(pw.Header(level: 1, text: l10n.abnormalGaitDiagnosisTitle));
    if (_diagnoses.isEmpty) {
      widgets.add(pw.Center(child: pw.Text(l10n.normalGaitMessage)));
    } else {
      final diagData = _diagnoses.map((d) {
        return [
          pw.Padding(
            padding: const pw.EdgeInsets.all(4.0),
            child: pw.Text(d['title']!, style: pw.TextStyle(color: PdfColors.red700, fontWeight: pw.FontWeight.bold, fontSize: 10)),
          ),
          pw.Padding(
            padding: const pw.EdgeInsets.all(4.0),
            child: pw.Text(d['desc']!, style: const pw.TextStyle(fontSize: 9)),
          ),
        ];
      }).toList();

      widgets.add(
          pw.Table(
            border: pw.TableBorder.all(color: PdfColors.grey300, width: 1),
            columnWidths: {0: const pw.FlexColumnWidth(1.5), 1: const pw.FlexColumnWidth(3)},
            children: diagData.map((row) => pw.TableRow(children: row)).toList(),
          )
      );
    }
    return widgets;
  }

  pw.TableRow _buildInfoRowPdf(String label, String value) {
    return pw.TableRow(
        children: [
          pw.Padding(
            padding: const pw.EdgeInsets.all(4),
            child: pw.Text(label, style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
          ),
          pw.Padding(
            padding: const pw.EdgeInsets.all(4),
            child: pw.Text(value, textAlign: pw.TextAlign.right, style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
          ),
        ]
    );
  }

  List<pw.Widget> _buildPdfKeyFramesWidgets(Map<String, pw.ImageProvider?> phaseImages, AppLocalizations l10n) {
    final List<pw.Widget> widgets = [];
    widgets.add(pw.Header(level: 1, text: l10n.keyFramesTitle));

    final cardWidth = PdfPageFormat.a4.availableWidth / 2 * 0.95;

    final rightCycle = _cycles.firstWhereOrNull((c) => c.foot == 'Right');
    final leftCycle = _cycles.firstWhereOrNull((c) => c.foot == 'Left');

    final phaseOrder = [
      MapEntry(GaitPhase.heelStrike, l10n.heelStrike),
      MapEntry(GaitPhase.midStance, l10n.midStance),
      MapEntry(GaitPhase.toeOff, l10n.toeOff),
      MapEntry(GaitPhase.midSwing, l10n.midSwing),
      MapEntry(GaitPhase.cycleEnd, l10n.cycleEnd),
    ];

    final List<pw.Widget> cards = [];
    for (final phaseEntry in phaseOrder) {
      final phaseKey = phaseEntry.key;
      final phaseName = phaseEntry.value;

      if(rightCycle != null && rightCycle.phases.containsKey(phaseKey)) {
        final title = "${l10n.sideRight} $phaseName";
        final image = phaseImages["Right_${phaseKey.name}"];
        final result = rightCycle.phases[phaseKey]!;
        cards.add(pw.Container(width: cardWidth, child: _buildPdfPhaseCard(title, image, result, l10n)));
      }
      if(leftCycle != null && leftCycle.phases.containsKey(phaseKey)) {
        final title = "${l10n.sideLeft} $phaseName";
        final image = phaseImages["Left_${phaseKey.name}"];
        final result = leftCycle.phases[phaseKey]!;
        cards.add(pw.Container(width: cardWidth, child: _buildPdfPhaseCard(title, image, result, l10n)));
      }
    }

    widgets.add(pw.Wrap(spacing: 8, runSpacing: 8, children: cards));
    return widgets;
  }

  pw.Widget _buildPdfPhaseCard(String title, pw.ImageProvider? image, GaitPhaseResult result, AppLocalizations l10n) {
    final tableData = result.instantaneousAngles.entries
        .where((e) => e.value != null)
        .map((e) => [ _getAngleDisplayName(e.key, l10n), _formatGaitAngleValue(l10n, e.key, e.value) ])
        .toList();

    final hasLandmarks = result.landmarks != null && result.landmarks!.isNotEmpty;
    final imgW = result.imageWidth ?? 480;
    final imgH = result.imageHeight ?? 640;

    return pw.Container(
      decoration: pw.BoxDecoration(border: pw.Border.all(color: PdfColors.grey300), borderRadius: pw.BorderRadius.circular(4)),
      child: pw.Column(
        children: [
          pw.Container(
            padding: const pw.EdgeInsets.all(4),
            color: PdfColors.grey100,
            child: pw.Text(title, style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9), textAlign: pw.TextAlign.center),
          ),
          pw.Container(
            height: 140,
            color: PdfColors.black,
            child: image != null
                ? pw.CustomPaint(
                    child: pw.Image(image, fit: pw.BoxFit.fill),
                    foregroundPainter: hasLandmarks
                        ? (PdfGraphics canvas, PdfPoint size) {
                            _drawGaitPdfSkeleton(canvas, size, result.landmarks!, imgW, imgH);
                          }
                        : null,
                  )
                : pw.Center(child: pw.Text(l10n.noImage)),
          ),
          pw.Padding(
            padding: const pw.EdgeInsets.all(4),
            child: pw.Table.fromTextArray(
              headers: [l10n.measurementItem, l10n.measuredAngle],
              data: tableData,
              headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 7, color: PdfColors.white),
              headerDecoration: const pw.BoxDecoration(color: PdfColors.blueGrey),
              cellStyle: const pw.TextStyle(fontSize: 7),
              border: pw.TableBorder.all(color: PdfColors.grey200, width: 0.5),
              columnWidths: {0: const pw.FlexColumnWidth(2), 1: const pw.FlexColumnWidth(1)},
            ),
          ),
        ],
      ),
    );
  }

  // ─── PDF 보행 스켈레톤 그리기 (GaitPosePainter와 동일) ───
  void _drawGaitPdfSkeleton(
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

    void drawLine(PdfPoint a, PdfPoint b, PdfColor color, {double width = 2}) {
      canvas
        ..setStrokeColor(color)
        ..setLineWidth(width)
        ..drawLine(a.x, a.y, b.x, b.y)
        ..strokePath();
    }

    void drawCircle(PdfPoint center, double radius, PdfColor color) {
      canvas
        ..setFillColor(color)
        ..drawEllipse(center.x, center.y, radius, radius)
        ..fillPath();
    }

    // 2점 수평각 연결 (노란색)
    final twoPointPairs = [
      [PoseLandmarkType.leftEyeOuter.index, PoseLandmarkType.rightEyeOuter.index],
      [PoseLandmarkType.leftEar.index, PoseLandmarkType.rightEar.index],
      [PoseLandmarkType.leftMouth.index, PoseLandmarkType.rightMouth.index],
      [PoseLandmarkType.leftShoulder.index, PoseLandmarkType.rightShoulder.index],
      [PoseLandmarkType.leftHip.index, PoseLandmarkType.rightHip.index],
      [PoseLandmarkType.leftKnee.index, PoseLandmarkType.rightKnee.index],
      [PoseLandmarkType.leftAnkle.index, PoseLandmarkType.rightAnkle.index],
      [PoseLandmarkType.leftFootIndex.index, PoseLandmarkType.rightFootIndex.index],
    ];
    for (final pair in twoPointPairs) {
      final a = getScaled(pair[0]);
      final b = getScaled(pair[1]);
      if (a != null && b != null) drawLine(a, b, PdfColors.yellow, width: 2);
    }

    // 3점 골격 연결 (파란색)
    final skeletonPairs = [
      [PoseLandmarkType.leftShoulder.index, PoseLandmarkType.leftHip.index],
      [PoseLandmarkType.rightShoulder.index, PoseLandmarkType.rightHip.index],
      [PoseLandmarkType.leftShoulder.index, PoseLandmarkType.leftElbow.index],
      [PoseLandmarkType.leftElbow.index, PoseLandmarkType.leftWrist.index],
      [PoseLandmarkType.rightShoulder.index, PoseLandmarkType.rightElbow.index],
      [PoseLandmarkType.rightElbow.index, PoseLandmarkType.rightWrist.index],
      [PoseLandmarkType.leftHip.index, PoseLandmarkType.leftKnee.index],
      [PoseLandmarkType.leftKnee.index, PoseLandmarkType.leftAnkle.index],
      [PoseLandmarkType.leftAnkle.index, PoseLandmarkType.leftFootIndex.index],
      [PoseLandmarkType.leftAnkle.index, PoseLandmarkType.leftHeel.index],
      [PoseLandmarkType.rightHip.index, PoseLandmarkType.rightKnee.index],
      [PoseLandmarkType.rightKnee.index, PoseLandmarkType.rightAnkle.index],
      [PoseLandmarkType.rightAnkle.index, PoseLandmarkType.rightFootIndex.index],
      [PoseLandmarkType.rightAnkle.index, PoseLandmarkType.rightHeel.index],
    ];
    for (final pair in skeletonPairs) {
      final a = getScaled(pair[0]);
      final b = getScaled(pair[1]);
      if (a != null && b != null) drawLine(a, b, PdfColors.blue, width: 2);
    }

    // 랜드마크 점 (빨간색)
    for (final entry in landmarks.entries) {
      final pt = toPdf(entry.value);
      drawCircle(pt, 3, PdfColors.red);
    }
  }

  List<pw.Widget> _buildPdfGraphsList(AppLocalizations l10n) {
    final List<pw.Widget> widgets = [];
    widgets.add(pw.Header(level: 1, text: l10n.cycleGraphsTitle));

    final rightCycle = _cycles.firstWhereOrNull((c) => c.foot == 'Right');
    final leftCycle = _cycles.firstWhereOrNull((c) => c.foot == 'Left');

    final Set<String> angleKeys = {};
    if (rightCycle != null) angleKeys.addAll(rightCycle.graphData.keys);
    if (leftCycle != null) angleKeys.addAll(leftCycle.graphData.keys);

    if (angleKeys.isNotEmpty) {
      for (final key in angleKeys) {
        widgets.add(_buildPdfChart(
            title: _getAngleDisplayName(key, l10n),
            rightData: rightCycle?.graphData[key],
            leftData: leftCycle?.graphData[key]
        ));
      }
    } else {
      widgets.add(_buildPdfChart(title: l10n.hipAngleGraph, rightData: rightCycle?.hipAngles, leftData: leftCycle?.hipAngles));
      widgets.add(_buildPdfChart(title: l10n.kneeAngleGraph, rightData: rightCycle?.kneeAngles, leftData: leftCycle?.kneeAngles));
      widgets.add(_buildPdfChart(title: l10n.ankleAngleGraph, rightData: rightCycle?.ankleAngles, leftData: leftCycle?.ankleAngles));
      widgets.add(_buildPdfChart(title: l10n.footAngleGraph, rightData: rightCycle?.footAngles, leftData: leftCycle?.footAngles));
    }
    return widgets;
  }

  pw.Widget _buildPdfChart({required String title, List<double>? rightData, List<double>? leftData}) {
    final List<_PdfPoint> rightSpots = (rightData ?? []).asMap().entries.map((e) => _PdfPoint(e.key / max(1, (rightData!.length - 1)) * 100, e.value)).toList();
    final List<_PdfPoint> leftSpots = (leftData ?? []).asMap().entries.map((e) => _PdfPoint(e.key / max(1, (leftData!.length - 1)) * 100, e.value)).toList();

    if (rightSpots.isEmpty && leftSpots.isEmpty) return pw.SizedBox();

    final allValues = [...(rightData ?? []), ...(leftData ?? [])];
    final doubleValues = allValues.cast<double>();
    double minYValue = doubleValues.isNotEmpty ? doubleValues.reduce(min) : 0;
    double maxYValue = doubleValues.isNotEmpty ? doubleValues.reduce(max) : 100;

    if (minYValue == maxYValue) {
      minYValue -= 10;
      maxYValue += 10;
    } else {
      minYValue = (minYValue / 5).floor() * 5.0 - 5;
      maxYValue = (maxYValue / 5).ceil() * 5.0 + 5;
    }
    final horizontalInterval = ((maxYValue - minYValue) / 4).ceilToDouble();

    return pw.Container(
        margin: const pw.EdgeInsets.only(bottom: 20),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Text(title, style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 14)),
          pw.SizedBox(height: 4),
          pw.Row(mainAxisAlignment: pw.MainAxisAlignment.end, children: [
            if (rightSpots.isNotEmpty) _buildLegendItemPdf(PdfColors.red, 'Right'),
            if (leftSpots.isNotEmpty) _buildLegendItemPdf(PdfColors.blue, 'Left'),
          ]),
          pw.SizedBox(height: 10),
          pw.Container(
            height: 200,
            child: pw.Chart(
              grid: pw.CartesianGrid(
                xAxis: pw.FixedAxis([0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100], divisions: true, format: (v) {
                  final intValue = v.toInt();
                  switch (intValue) { case 0: return 'HS'; case 30: return 'MS'; case 60: return 'TO'; case 80: return 'MSw'; case 100: return 'CE'; default: return ''; }
                }, textStyle: const pw.TextStyle(fontSize: 8)),
                yAxis: pw.FixedAxis([minYValue, minYValue + horizontalInterval, minYValue + horizontalInterval*2, minYValue + horizontalInterval*3, maxYValue], divisions: true, format: (v) => v.toStringAsFixed(0), textStyle: const pw.TextStyle(fontSize: 8)),
              ),
              datasets: [
                if (rightSpots.isNotEmpty) pw.LineDataSet<_PdfPoint>(data: rightSpots, color: PdfColors.red, lineWidth: 2),
                if (leftSpots.isNotEmpty) pw.LineDataSet<_PdfPoint>(data: leftSpots, color: PdfColors.blue, lineWidth: 2),
              ],
            ),
          ),
        ])
    );
  }

  pw.Widget _buildLegendItemPdf(PdfColor color, String text) {
    return pw.Padding(padding: const pw.EdgeInsets.only(left: 16.0), child: pw.Row(children: [pw.Container(width: 12, height: 4, color: color), pw.SizedBox(width: 4), pw.Text(text, style: const pw.TextStyle(fontSize: 9))]));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    String genderDisplay = _getLocalizedGender(l10n, widget.patientSex);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('${widget.patientName} ($genderDisplay) - ${l10n.gaitAnalysis}'),
        actions: [
          IconButton(icon: const Icon(Icons.download), onPressed: _isProcessing ? null : () => _saveToDevice(l10n), tooltip: l10n.saveToDevice),
          IconButton(icon: const Icon(Icons.share), onPressed: _isProcessing ? null : () => _shareResult(l10n), tooltip: l10n.shareResult),
        ],
        bottom: TabBar(controller: _tabController, tabs: [
          //[Modified] 요약 탭(Summary Tab) 제거 (주석 처리 또는 삭제)
          //Tab(icon: const Icon(Icons.summarize), text: l10n.summaryTab),
          Tab(icon: const Icon(Icons.playlist_add_check), text: l10n.diagnosisTab),
          Tab(icon: const Icon(Icons.camera_alt), text: l10n.keyFramesTab),
          Tab(icon: const Icon(Icons.show_chart), text: l10n.graphsTab),
        ]),
      ),
      body: Stack(children: [
        SafeArea(top: false, bottom: true, child: TabBarView(controller: _tabController, children: [
          // [Modified] 요약 화면(Summary View) 제거 (순서 중요: 위 탭 순서와 일치해야 함)
          // Container(color: Colors.white, child: SingleChildScrollView(child: _buildSummaryTab(l10n))),
          _buildDiagnosisTab(l10n),
          _buildPhasesTab(l10n),
          _buildGraphsTab(l10n),
        ])),
        if (_isProcessing) Container(color: Colors.black.withOpacity(0.5), child: Center(child: Container(padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16), decoration: BoxDecoration(color: Colors.black.withOpacity(0.8), borderRadius: BorderRadius.circular(12)), child: Column(mainAxisSize: MainAxisSize.min, children: [const CircularProgressIndicator(color: Colors.white), const SizedBox(height: 16), Text(l10n.pdfGeneratingMessage, style: const TextStyle(color: Colors.white, fontSize: 16))])))),
      ]),
    );
  }

  Widget _buildSummaryTab(AppLocalizations l10n) {
    return Padding(padding: const EdgeInsets.all(16.0), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [_buildPatientInfoCard(l10n), const SizedBox(height: 16), _buildSummaryTableCard(l10n)]));
  }

  Widget _buildPatientInfoCard(AppLocalizations l10n) {
    return Card(elevation: 2, child: Padding(padding: const EdgeInsets.all(16.0), child: Column(children: [
      _buildInfoRow("${l10n.nameLabel}:", widget.patientName),
      _buildInfoRow("${l10n.sexLabel}:", _getLocalizedGender(l10n, widget.patientSex)),
      _buildInfoRow("${l10n.analysisDate}:", DateFormat('yyyy-MM-dd').format(DateTime.now())),
    ])));
  }

  Widget _buildSummaryTableCard(AppLocalizations l10n) {
    return Card(elevation: 2, child: Padding(padding: const EdgeInsets.all(16.0), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(l10n.report, style: Theme.of(context).textTheme.titleLarge),
      const Divider(),
      _buildInfoRow(l10n.totalStrides, '${_summary.totalStrides}'),
      _buildInfoRow(l10n.totalSteps, '${_summary.totalSteps}'),
      _buildInfoRow(l10n.avgStrideLength, '${_summary.avgStrideLengthCm.toStringAsFixed(1)} cm'),
      _buildInfoRow(l10n.avgStepLength, '${_summary.avgStepLengthCm.toStringAsFixed(1)} cm'),
      _buildInfoRow(l10n.avgStepWidth, '${_summary.avgStepWidthCm.toStringAsFixed(1)} cm'),
      _buildInfoRow(l10n.avgCadence, '${_summary.avgStepRateStepsPerMin.toStringAsFixed(1)} steps/min'),
      _buildInfoRow(l10n.avgStrideTime, '${_summary.avgStrideTimeSec.toStringAsFixed(2)} s'),
      _buildInfoRow(l10n.avgStepTime, '${_summary.avgStepTimeSec.toStringAsFixed(2)} s'),
      _buildInfoRow(l10n.avgWalkingSpeed, '${_summary.avgWalkingSpeedMps.toStringAsFixed(2)} m/s'),
    ])));
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(padding: const EdgeInsets.symmetric(vertical: 4.0), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black54)), Text(value, style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold))]));
  }

  Widget _buildDiagnosisTab(AppLocalizations l10n) {
    if (_diagnoses.isEmpty) {
      return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [const Icon(Icons.check_circle_outline, color: Colors.green, size: 80), const SizedBox(height: 16), Text(l10n.normalGait, style: Theme.of(context).textTheme.headlineMedium), Text(l10n.normalGaitMessage)]));
    }
    return ListView.builder(padding: const EdgeInsets.all(16.0), itemCount: _diagnoses.length, itemBuilder: (context, index) {
      final diagnosis = _diagnoses[index];
      return Card(elevation: 2, margin: const EdgeInsets.only(bottom: 12.0), child: Padding(padding: const EdgeInsets.all(12.0), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(diagnosis['title']!, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.red[700], fontWeight: FontWeight.bold)),
        const Divider(),
        Text(diagnosis['desc']!, style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.4)),
      ])));
    });
  }

  Widget _buildPhasesTab(AppLocalizations l10n) {
    if (_cycles.isEmpty) return Center(child: Text(l10n.noGaitCyclesFound));
    final List<MapEntry<String, GaitPhaseResult?>> pagesToShow = [];
    final rightCycle = _cycles.firstWhereOrNull((c) => c.foot == 'Right');
    final leftCycle = _cycles.firstWhereOrNull((c) => c.foot == 'Left');
    final phaseOrder = [MapEntry(GaitPhase.heelStrike, l10n.heelStrike), MapEntry(GaitPhase.midStance, l10n.midStance), MapEntry(GaitPhase.toeOff, l10n.toeOff), MapEntry(GaitPhase.midSwing, l10n.midSwing), MapEntry(GaitPhase.cycleEnd, l10n.cycleEnd)];

    for (final phaseEntry in phaseOrder) {
      if (rightCycle != null && rightCycle.phases.containsKey(phaseEntry.key)) pagesToShow.add(MapEntry("${l10n.sideRight} ${phaseEntry.value}", rightCycle.phases[phaseEntry.key]));
      if (leftCycle != null && leftCycle.phases.containsKey(phaseEntry.key)) pagesToShow.add(MapEntry("${l10n.sideLeft} ${phaseEntry.value}", leftCycle.phases[phaseEntry.key]));
    }
    if (pagesToShow.isEmpty) return Center(child: Text(l10n.noGaitPhasesFound));

    final totalPages = pagesToShow.length;

    return Stack(
      children: [
        // 메인 PageView
        PageView.builder(
          controller: _phasePageController,
          itemCount: totalPages,
          onPageChanged: (index) => setState(() => _currentPhaseIndex = index),
          itemBuilder: (context, index) {
            final pageData = pagesToShow[index];
            if (pageData.value == null) return Center(child: Text("${pageData.key} ${l10n.dataNotFound}"));
            return _buildGaitPhaseDetailPage(pageData.key, pageData.value!, l10n);
          },
        ),

        // 좌측 화살표 버튼
        if (_currentPhaseIndex > 0)
          Positioned(
            left: 4,
            top: 0,
            bottom: 0,
            child: Center(
              child: Material(
                color: Colors.black54,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    _phasePageController.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Icon(Icons.chevron_left, color: Colors.white, size: 32),
                  ),
                ),
              ),
            ),
          ),

        // 우측 화살표 버튼
        if (_currentPhaseIndex < totalPages - 1)
          Positioned(
            right: 4,
            top: 0,
            bottom: 0,
            child: Center(
              child: Material(
                color: Colors.black54,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    _phasePageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Icon(Icons.chevron_right, color: Colors.white, size: 32),
                  ),
                ),
              ),
            ),
          ),

        // 하단 페이지 인디케이터
        Positioned(
          left: 0,
          right: 0,
          bottom: 8,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(totalPages, (i) {
              final isActive = i == _currentPhaseIndex;
              return GestureDetector(
                onTap: () {
                  _phasePageController.animateToPage(i,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                child: Container(
                  width: isActive ? 12 : 8,
                  height: isActive ? 12 : 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isActive ? Colors.blue : Colors.grey.shade400,
                    border: Border.all(color: Colors.white, width: 1),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildGaitPhaseDetailPage(String title, GaitPhaseResult phaseResult, AppLocalizations l10n) {
    final tableRows = phaseResult.instantaneousAngles.entries
        .where((e) => e.value != null)
        .map((e) {
      String valueText = _formatGaitAngleValue(l10n, e.key, e.value);
      return DataRow(cells: [
        DataCell(Text(_getAngleDisplayName(e.key, l10n), style: const TextStyle(fontSize: 11))),
        DataCell(Text(valueText, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold))),
      ]);
    }).toList();

    final imageExists = phaseResult.imagePath != null && File(phaseResult.imagePath!).existsSync();
    final hasLandmarks = phaseResult.landmarks != null && phaseResult.landmarks!.isNotEmpty;
    final imgW = phaseResult.imageWidth ?? 480;
    final imgH = phaseResult.imageHeight ?? 640;
    final effectiveViewType = widget.viewType ?? AnalysisViewType.gaitFront;

    return SingleChildScrollView(padding: const EdgeInsets.all(16.0), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(title, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold), textAlign: TextAlign.center),
      const SizedBox(height: 16),
      Container(
        height: 400,
        decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade400), color: Colors.black),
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
                        errorBuilder: (c, e, s) => Center(child: Text(l10n.imageLoadFailed, style: const TextStyle(color: Colors.white))),
                      ),
                      if (hasLandmarks)
                        CustomPaint(
                          size: Size(imgW, imgH),
                          painter: GaitPosePainter(
                            pose: null,
                            imageSize: Size(imgW, imgH),
                            l10n: l10n,
                            viewType: effectiveViewType,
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
      SizedBox(width: double.infinity, child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [SingleChildScrollView(scrollDirection: Axis.horizontal, child: DataTable(
          columns: [DataColumn(label: Text(l10n.measurementItem)), DataColumn(label: Text(l10n.measuredAngle), numeric: true)],
          rows: tableRows, headingRowHeight: 40, dataRowMinHeight: 35, dataRowMaxHeight: 35, columnSpacing: 20, horizontalMargin: 12))])),
    ]));
  }

  Widget _buildGraphsTab(AppLocalizations l10n) {
    final rightCycle = _cycles.firstWhereOrNull((c) => c.foot == 'Right');
    final leftCycle = _cycles.firstWhereOrNull((c) => c.foot == 'Left');
    if (rightCycle == null && leftCycle == null) return Center(child: Text(l10n.noGaitCyclesForGraph));

    final Set<String> angleKeys = {};
    if (rightCycle != null) angleKeys.addAll(rightCycle.graphData.keys);
    if (leftCycle != null) angleKeys.addAll(leftCycle.graphData.keys);

    if (angleKeys.isEmpty) {
      return ListView(padding: const EdgeInsets.all(16.0), children: [
        _buildAngleChart(title: l10n.hipAngleGraph, rightData: rightCycle?.hipAngles, leftData: leftCycle?.hipAngles),
        _buildAngleChart(title: l10n.kneeAngleGraph, rightData: rightCycle?.kneeAngles, leftData: leftCycle?.kneeAngles),
        _buildAngleChart(title: l10n.ankleAngleGraph, rightData: rightCycle?.ankleAngles, leftData: leftCycle?.ankleAngles),
        _buildAngleChart(title: l10n.footAngleGraph, rightData: rightCycle?.footAngles, leftData: leftCycle?.footAngles),
      ]);
    }

    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: angleKeys.map((key) {
        return _buildAngleChart(
          title: _getAngleDisplayName(key, l10n),
          rightData: rightCycle?.graphData[key],
          leftData: leftCycle?.graphData[key],
        );
      }).toList(),
    );
  }

  Widget _buildAngleChart({required String title, List<double>? rightData, List<double>? leftData}) {
    final List<FlSpot> rightSpots = (rightData ?? []).asMap().entries.map((e) => FlSpot(e.key / max(1, (rightData!.length - 1)) * 100, e.value)).toList();
    final List<FlSpot> leftSpots = (leftData ?? []).asMap().entries.map((e) => FlSpot(e.key / max(1, (leftData!.length - 1)) * 100, e.value)).toList();
    if (rightSpots.isEmpty && leftSpots.isEmpty) return const SizedBox.shrink();

    final List<double> allValues = [...(rightData ?? []), ...(leftData ?? [])];
    double minYValue; double maxYValue;
    if (allValues.isEmpty) { minYValue = 0; maxYValue = 100; } else { final doubleValues = allValues.cast<double>(); minYValue = doubleValues.reduce(min); maxYValue = doubleValues.reduce(max); }
    if (minYValue == maxYValue) { minYValue -= 10; maxYValue += 10; } else { minYValue = (minYValue / 5).floor() * 5.0 - 5; maxYValue = (maxYValue / 5).ceil() * 5.0 + 5; }
    final horizontalInterval = ((maxYValue - minYValue) / 4).ceilToDouble();

    return Card(elevation: 2, margin: const EdgeInsets.only(bottom: 20.0), child: Padding(padding: const EdgeInsets.fromLTRB(16, 16, 16, 12), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
      const SizedBox(height: 4),
      Row(mainAxisAlignment: MainAxisAlignment.end, children: [if (rightSpots.isNotEmpty) _buildLegendItem(Colors.red, 'Right'), if (leftSpots.isNotEmpty) _buildLegendItem(Colors.blue, 'Left')]),
      const SizedBox(height: 16),
      AspectRatio(aspectRatio: 1.7, child: LineChart(LineChartData(titlesData: FlTitlesData(bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 32, interval: 10, getTitlesWidget: (value, meta) { String text; final intValue = value.toInt(); switch (intValue) { case 0: text = 'HS'; break; case 30: text = 'MS'; break; case 60: text = 'TO'; break; case 80: text = 'MSw'; break; case 100: text = 'CE'; break; default: return const SizedBox.shrink(); } return SideTitleWidget(meta: meta, space: 4, child: Text(text, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500), textAlign: TextAlign.center)); })), leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40, interval: horizontalInterval, getTitlesWidget: (value, meta) { if (value == minYValue || value == maxYValue) return const SizedBox.shrink(); return Padding(padding: const EdgeInsets.only(right: 4.0), child: Text(value.toStringAsFixed(0), style: const TextStyle(fontSize: 10), textAlign: TextAlign.right)); })), topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)), rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false))), minX: 0, maxX: 100, minY: minYValue, maxY: maxYValue, lineBarsData: [if (rightSpots.isNotEmpty) LineChartBarData(spots: rightSpots, isCurved: true, color: Colors.red, barWidth: 3, dotData: const FlDotData(show: false), belowBarData: BarAreaData(show: true, color: Colors.red.withOpacity(0.1))), if (leftSpots.isNotEmpty) LineChartBarData(spots: leftSpots, isCurved: true, color: Colors.blue, barWidth: 3, dotData: const FlDotData(show: false), belowBarData: BarAreaData(show: true, color: Colors.blue.withOpacity(0.1)))] , gridData: FlGridData(show: true, drawVerticalLine: true, verticalInterval: 10, drawHorizontalLine: true, horizontalInterval: horizontalInterval), borderData: FlBorderData(show: true, border: Border.all(color: Colors.grey.shade300))))),
    ])));
  }

  Widget _buildLegendItem(Color color, String text) {
    return Padding(padding: const EdgeInsets.only(left: 16.0), child: Row(children: [Container(width: 12, height: 4, color: color), const SizedBox(width: 4), Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))]));
  }
}