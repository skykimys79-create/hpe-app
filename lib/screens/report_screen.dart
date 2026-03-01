// lib/screens/report_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hpe/models/report_model.dart';
import 'package:hpe/services/database_service.dart';
import 'package:open_filex/open_filex.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'dart:convert';
import 'package:hpe/models/golf_analysis_result.dart';
import 'package:hpe/screens/golf_result_screen.dart';
import 'package:hpe/models/static_analysis_result.dart';
import 'package:hpe/screens/static_result_screen.dart';
import 'package:hpe/models/movement_analysis_result.dart';
import 'package:hpe/screens/gait_result_screen.dart';
import 'package:hpe/screens/movement_result_screen.dart';
import 'package:intl/intl.dart';
import 'package:hpe/widgets/premium_guard.dart'; // [필수] PremiumGuard 임포트

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => ReportScreenState();
}

class ReportScreenState extends State<ReportScreen> with WidgetsBindingObserver {
  late Future<List<Report>> _reportsFuture;
  bool _isDeleteMode = false;
  final Set<int> _selectedReportIds = <int>{};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    refreshReportList();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      refreshReportList();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void refreshReportList() {
    if (mounted) {
      setState(() {
        _reportsFuture = DatabaseService.instance.getAllReports();
        if (!_isDeleteMode) {
          _selectedReportIds.clear();
        }
      });
    }
  }

  /// 다국어 지원을 위한 분석 명칭 변환 헬퍼 함수
  String _getLocalizedAnalysisType(AppLocalizations l10n, String typeKey) {
    if (typeKey == '골프 분석' || typeKey == 'Golf Analysis') {
      return l10n.analysisGolf;
    }

    switch (typeKey) {
      case 'posture':
        return l10n.analysisPosture;
      case 'headneck':
        return l10n.analysisHeadNeck;
      case 'hipleg':
        return l10n.analysisHipleg;
      case 'spine':
        return l10n.analysisSpine;
      case 'scoliosis':
        return l10n.analysisScoliosis;
      case 'overheadSquat':
        return l10n.analysisOverheadSquat;
      case 'slr':
        return l10n.slrTest;
      case 'movement':
        return l10n.analysisMovement;
      case 'gait':
        return l10n.analysisGait;
      case 'golf':
        return l10n.analysisGolf;
      default:
        return typeKey;
    }
  }

  /// 다국어 지원을 위한 성별 변환 헬퍼 함수
  String _getLocalizedGender(AppLocalizations l10n, String genderKey) {
    if (genderKey.toLowerCase() == 'male' || genderKey == '남성') {
      return l10n.genderMale;
    } else if (genderKey.toLowerCase() == 'female' || genderKey == '여성') {
      return l10n.genderFemale;
    }
    return genderKey;
  }

  Future<void> _openNativeResult(Report report) async {
    final l10n = AppLocalizations.of(context)!;

    String patientName = l10n.unknown;
    String patientSex = l10n.unknown;
    final titleParts = report.title.split(';');

    if (titleParts.length == 3) {
      patientName = titleParts[1];
      patientSex = _getLocalizedGender(l10n, titleParts[2]);
    }
    try {
      final Map<String, dynamic> dataMap = jsonDecode(report.analysisData);

      if (report.analysisType == 'golf') {
        final GolfAnalysisResult golfResult = GolfAnalysisResult.fromJson(dataMap);

        bool isSideView = false;
        final addressPhase = golfResult.phases[GolfSwingPhase.address];
        if (addressPhase != null) {
          if (addressPhase.angles['LLA'] != null ||
              addressPhase.angles['PTA'] != null ||
              addressPhase.angles['HeadLevel'] != null) {
            isSideView = true;
          }
        }

        if (mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => GolfResultScreen(
                analysisResult: golfResult,
                patientName: patientName,
                patientSex: patientSex,
                isSideView: isSideView,
              ),
            ),
          );
        }
      } else if (report.analysisType == 'gait') {
        final MovementAnalysisResult gaitResult =
        MovementAnalysisResult.fromJson(dataMap);
        if (mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => GaitResultScreen(
                analysisResult: gaitResult,
                patientName: patientName,
                patientSex: patientSex,
              ),
            ),
          );
        }
      } else if (report.analysisType.isNotEmpty &&
          (report.analysisType == 'movement' ||
              report.analysisData.contains('"movementCycles"') ||
              [
                'squat',
                'pushup',
                'lunge',
                'pullup',
                'situp',
                'bridge',
                'burpee',
                'jumping_jack',
                'plank',
                'deadlift',
                'other'
              ].contains(report.analysisType))) {
        final MovementAnalysisResult movementResult =
        MovementAnalysisResult.fromJson(dataMap);
        if (mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MovementResultScreen(
                analysisResult: movementResult,
                patientName: patientName,
                patientSex: patientSex,
                exerciseName: titleParts[0],
              ),
            ),
          );
        }
      } else if ([
        'posture',
        'headneck',
        'hipleg',
        'scoliosis',
        'overheadSquat',
        'slr'
      ].contains(report.analysisType)) {
        final StaticAnalysisResult staticResult =
        StaticAnalysisResult.fromJson(dataMap);
        if (mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => StaticResultScreen(
                result: staticResult,
              ),
            ),
          );
        }
      } else if (report.analysisType == '_pdf_legacy' &&
          dataMap.containsKey('pdfPath')) {
        final path = dataMap['pdfPath'];
        if (await File(path).exists()) {
          final result = await OpenFilex.open(path);
          if (result.type != ResultType.done && mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.pdfViewerError(result.message))),
            );
          }
        } else {
          throw Exception(l10n.pdfNotFoundError);
        }
      } else {
        throw Exception(l10n.errorUnsupportedAnalysisType(report.analysisType));
      }
    } catch (e) {
      debugPrint("결과 리포트 로드 실패: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.errorOccurred(e.toString()))),
        );
      }
    }
  }

  void _toggleDeleteMode() {
    setState(() {
      _isDeleteMode = !_isDeleteMode;
      _selectedReportIds.clear();
    });
  }

  Future<void> _deleteSelectedReports() async {
    if (_selectedReportIds.isEmpty) {
      _toggleDeleteMode();
      return;
    }

    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteConfirmation),
        content:
        Text(l10n.deleteConfirmationMessage(_selectedReportIds.length)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      await DatabaseService.instance.deleteReports(_selectedReportIds.toList());
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(l10n.reportsDeleted(_selectedReportIds.length))),
      );
      _isDeleteMode = false;
      refreshReportList();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1.0,
        leading: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Image.asset('assets/images/logo.png'),
        ),
        title: Text(
          l10n.reportScreenTitle,
          style:
          const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        actions: [
          if (_isDeleteMode)
            IconButton(
              icon: const Icon(Icons.check, color: Colors.green),
              tooltip: l10n.deleteSelectedItems,
              onPressed: _deleteSelectedReports,
            ),
          IconButton(
            icon: Icon(
              _isDeleteMode ? Icons.cancel_outlined : Icons.delete_outline,
              color: _isDeleteMode ? Colors.red : Colors.black54,
            ),
            tooltip: _isDeleteMode ? l10n.cancel : l10n.deleteReport,
            onPressed: _toggleDeleteMode,
          ),
        ],
      ),
      body: FutureBuilder<List<Report>>(
        future: _reportsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
                child: Text(l10n.errorOccurred(snapshot.error.toString())));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Text(
                l10n.noSavedReports,
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
            );
          }

          final reports = snapshot.data!;
          return ListView.separated(
            padding: const EdgeInsets.all(16.0),
            itemCount: reports.length,
            itemBuilder: (context, index) {
              final report = reports[index];
              final isSelected = _selectedReportIds.contains(report.id);

              final titleParts = report.title.split(';');
              String displayTitle;
              IconData iconData = Icons.article;

              if (titleParts.length == 3) {
                String typeKey = (report.analysisType.isNotEmpty)
                    ? report.analysisType
                    : titleParts[0];

                final name = titleParts[1];
                final rawGender = titleParts[2];

                if (typeKey == '골프 분석') typeKey = 'golf';

                final localizedType = _getLocalizedAnalysisType(l10n, typeKey);
                final localizedGender = _getLocalizedGender(l10n, rawGender);

                DateTime? parsedDate = DateTime.tryParse(report.date);
                final formattedDate = parsedDate != null
                    ? DateFormat('yyyy.MM.dd HH:mm').format(parsedDate)
                    : report.date;

                displayTitle = l10n.reportListTitleFormat(
                    name, localizedGender, localizedType, formattedDate);

                if (typeKey == 'golf') {
                  iconData = Icons.golf_course;
                } else if (typeKey == 'gait') {
                  iconData = Icons.directions_walk;
                } else if (typeKey == 'posture') {
                  iconData = Icons.accessibility_new;
                } else if (typeKey == 'headneck') {
                  iconData = Icons.person_pin;
                } else if (typeKey == 'hipleg') {
                  iconData = Icons.airline_stops;
                } else if (typeKey == 'scoliosis') {
                  iconData = Icons.sync_problem;
                } else if (typeKey == 'overheadSquat') {
                  iconData = Icons.fitness_center;
                } else if (typeKey == 'slr') {
                  iconData = Icons.accessibility_new;
                } else if (typeKey.isNotEmpty &&
                    (typeKey == 'movement' ||
                        report.analysisData.contains('"movementCycles"') ||
                        [
                          'squat',
                          'pushup',
                          'lunge',
                          'pullup',
                          'situp',
                          'bridge',
                          'burpee',
                          'jumping_jack',
                          'plank',
                          'deadlift',
                          'other'
                        ].contains(typeKey))) {
                  iconData = Icons.directions_run;
                } else if (typeKey == '_pdf_legacy') {
                  iconData = Icons.picture_as_pdf;
                }
              } else {
                displayTitle = "${report.title}, ${report.date}";
                if (report.analysisType == '_pdf_legacy') {
                  iconData = Icons.picture_as_pdf;
                }
              }

              // [수정] PremiumGuard로 리포트 카드 잠금
              // 삭제 모드일 때는 선택/삭제를 위해 잠금을 해제(isFreeFeature: true)합니다.
              return PremiumGuard(
                isFreeFeature: _isDeleteMode,
                child: Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: _isDeleteMode
                        ? Checkbox(
                      value: isSelected,
                      onChanged: (bool? value) {
                        setState(() {
                          if (value == true) {
                            _selectedReportIds.add(report.id!);
                          } else {
                            _selectedReportIds.remove(report.id!);
                          }
                        });
                      },
                    )
                        : Icon(iconData, color: Colors.deepPurple, size: 36),
                    title: Text(
                      displayTitle,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    trailing: !_isDeleteMode
                        ? const Icon(Icons.arrow_forward_ios, size: 16)
                        : null,
                    onTap: () {
                      if (_isDeleteMode) {
                        setState(() {
                          if (isSelected) {
                            _selectedReportIds.remove(report.id!);
                          } else {
                            _selectedReportIds.add(report.id!);
                          }
                        });
                      } else {
                        // 일반 모드에서는 PremiumGuard가 활성화되어
                        // 무료 회원은 Paywall이 뜨고, 유료 회원은 이 함수가 실행됩니다.
                        _openNativeResult(report);
                      }
                    },
                    selected: _isDeleteMode && isSelected,
                    selectedTileColor: Colors.deepPurple.withOpacity(0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              );
            },
            separatorBuilder: (context, index) => const Divider(),
          );
        },
      ),
    );
  }
}