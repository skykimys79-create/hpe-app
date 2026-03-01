// lib/screens/main_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hpe/models/exercise_model.dart';
import 'package:hpe/providers/analysis_provider.dart';
import 'package:hpe/providers/locale_provider.dart';
import 'package:hpe/providers/movement_analysis_provider.dart';
import 'package:hpe/screens/analysis_screen.dart';
import 'package:hpe/screens/body_part_disease_screen.dart';
import 'package:hpe/screens/exercise_list_screen.dart';
import 'package:hpe/screens/golf_analysis_screen.dart';
import 'package:hpe/screens/movement_analysis_screen.dart';
import 'package:hpe/screens/report_screen.dart';
import 'package:hpe/screens/mypage_exercise_list_screen.dart';
import 'package:hpe/screens/update_screen.dart';
import 'package:hpe/screens/gait_analysis_screen.dart';
import 'package:hpe/services/exercise_data_service.dart';
import 'package:provider/provider.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/screens/setting_screen.dart';
import 'package:hpe/utils/exercise_l10n_helper.dart';

class MainScreen extends StatefulWidget {
  final int? initialIndex;
  const MainScreen({super.key, this.initialIndex});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  late final List<Widget> _pages;

  final GlobalKey<ReportScreenState> _reportScreenKey = GlobalKey<ReportScreenState>();

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex ?? 0;
    _pages = [
      const MainContent(),
      ReportScreen(key: _reportScreenKey),
      const MypageExerciseListScreen(),
      const SettingScreen(),
      const UpdateScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _currentIndex == 0 ? _buildAppBar(context) : null,
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          if (index == 1 && _currentIndex != 1) {
            _reportScreenKey.currentState?.refreshReportList();
          }
          setState(() => _currentIndex = index);
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey[600],
        selectedFontSize: 12,
        unselectedFontSize: 12,
        elevation: 5.0,
        items: [
          BottomNavigationBarItem(icon: const Icon(Icons.home), label: l10n.home),
          BottomNavigationBarItem(icon: const Icon(Icons.bar_chart), label: l10n.report),
          BottomNavigationBarItem(icon: const Icon(Icons.person), label: l10n.mypage),
          BottomNavigationBarItem(icon: const Icon(Icons.settings), label: l10n.settings),
          BottomNavigationBarItem(icon: const Icon(Icons.update), label: l10n.update),
        ],
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    final provider = Provider.of<LocaleProvider>(context, listen: false);
    final l10n = AppLocalizations.of(context)!;

    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0.0,
      scrolledUnderElevation: 0,
      leading: Padding(
        padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
        child: Image.asset('assets/images/logo.png', fit: BoxFit.contain),
      ),
      title: Text(
        l10n.appTitle,
        style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 22),
      ),
      centerTitle: true,
      actions: [
        PopupMenuButton<Locale>(
          tooltip: l10n.language,
          onSelected: (locale) {
            provider.setLocale(locale);
          },
          icon: const Icon(Icons.language, color: Colors.black54), // 지구본 아이콘
          itemBuilder: (BuildContext context) {
            return L10n.all.map((locale) {
              String language;
              if (locale.languageCode == 'ko') {language = l10n.korean;}// "한국어"
              else if (locale.languageCode == 'zh') {language = l10n.chinese;}//중국어 본토
              else if (locale.languageCode == 'ja') {language = l10n.japanese;}//일본어
              else if (locale.languageCode == 'fr') {language = l10n.french;} // 프랑스어
              else if (locale.languageCode == 'it') {language = l10n.italian;}  // 이탈리아어
              else if (locale.languageCode == 'ar') {language = l10n.arabic;} // 아랍어
              else if (locale.languageCode == 'hi') {language = l10n.hindi;}  // 힌디어
              else if (locale.languageCode == 'de') {language = l10n.german;}  // 독일어
              else if (locale.languageCode == 'es') { language = l10n.spanish; }
              else {
                language = l10n.english; // "English"
              }
              return PopupMenuItem<Locale>(value: locale, child: Text(language));
            }).toList();
          },
        ),
      ],
    );
  }
}

// ▼▼▼ MainContent (그리드 UI 수정 부분) ▼▼▼
class MainContent extends StatefulWidget {
  const MainContent({super.key});

  @override
  State<MainContent> createState() => _MainContentState();
}

class _MainContentState extends State<MainContent> {
  int _selectedCategoryIndex = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final exerciseService = ExerciseDataService();

    // 1. [정적 검사] 데이터
    final List<Map<String, dynamic>> staticItems = [
      {
        'image': 'assets/images/posture.png',
        'label': l10n.postureAnalysis,
        'analysisTypeKey': 'posture',
        'screen': AnalysisScreen(
          title: l10n.postureAnalysis,
          bottomImagePaths: const [
            'assets/images/front.png',
            'assets/images/back.png',
            'assets/images/rside.png',
            'assets/images/lside.png',
            'assets/images/pdf_logo.png',
          ],
        ),
      },
      {
        'image': 'assets/images/headneck.png',
        'label': l10n.headAndNeck,
        'analysisTypeKey': 'headneck',
        'screen': AnalysisScreen(
          title: l10n.headAndNeck,
          bottomImagePaths: const [
            'assets/images/standing_headneck_front.png',
            'assets/images/standing_headneck_back.png',
            'assets/images/standing_headneck_rside.png',
            'assets/images/standing_headneck_lside.png',
            'assets/images/standing_back_rside_bending.png',
            'assets/images/standing_back_lside_bending.png',
            'assets/images/pdf_logo.png',
          ],
        ),
      },
      {
        'image': 'assets/images/lumbopelvis.png',
        'label': l10n.pelvisAndLegs,
        'analysisTypeKey': 'hipleg',
        'screen': AnalysisScreen(
          title: l10n.pelvisAndLegs,
          bottomImagePaths: const [
            'assets/images/lumbopelvis.png',
            'assets/images/lower_squat_front.png',
            'assets/images/one_leg_back_rt.png',
            'assets/images/one_leg_back_lt.png',
            'assets/images/pkb_rt.png',
            'assets/images/pkb_lt.png',
            'assets/images/pdf_logo.png',
          ],
        ),
      },
      // ▼▼▼ [수정] 측만증 검사를 3가지 모드(앞면, 뒷면, 굽힘)로 확장 ▼▼▼
      {
        'image': 'assets/images/scoliosis.png',
        'label': l10n.scoliosisAnalysis,
        'analysisTypeKey': 'scoliosis',
        'screen': AnalysisScreen(
          title: l10n.scoliosisAnalysis,
          bottomImagePaths: const [
            'assets/images/front.png',
            'assets/images/back.png',
            'assets/images/scoliosis_bending.png',
            'assets/images/pdf_logo.png',
          ],
        ),
      },
      // ▲▲▲ [수정 완료] ▲▲▲
      {
        'image': 'assets/images/overhead_squat.png',
        'label': l10n.overheadSquat,
        'analysisTypeKey': 'overheadSquat',
        'screen': AnalysisScreen(
          title: l10n.overheadSquat,
          bottomImagePaths: const [
            'assets/images/squat_front.png',
            'assets/images/squat_back.png',
            'assets/images/squat_rside.png',
            'assets/images/squat_lside.png',
            'assets/images/pdf_logo.png',
          ],
        ),
      },
      {
        'image': 'assets/images/slr_icon.png',
        'label': l10n.slrTest,
        'analysisTypeKey': 'slr',
        'screen': AnalysisScreen(
          title: l10n.slrTest,
          bottomImagePaths: const [
            'assets/images/slr_rside.png',
            'assets/images/slr_lside.png',
            'assets/images/pdf_logo.png',
          ],
        ),
      },
    ];
    // 2. [움직임 검사] 데이터
    final List<Map<String, dynamic>> movementItems = [
      {
        'image': 'assets/images/move.png',
        'label': l10n.movementAnalysis,
        'screen': MovementAnalysisScreen(
          title: l10n.movementAnalysis,
          bottomImagePaths: const [
            'assets/images/front.png',
            'assets/images/back.png',
            'assets/images/rside.png',
            'assets/images/lside.png',
            'assets/images/pdf_logo.png',
          ],
        ),
      },
      {
        'image': 'assets/images/gait.png',
        'label': l10n.gaitAnalysis,
        'screen': GaitAnalysisScreen(
          title: l10n.gaitAnalysis,
          bottomImagePaths: const [
            'assets/images/front.png',
            'assets/images/back.png',
            'assets/images/rside.png',
            'assets/images/lside.png',
            'assets/images/pdf_logo.png',
          ],
        ),
      },
      {
        'image': 'assets/images/golf.png',
        'label': l10n.golfAnalysis,
        'screen': GolfAnalysisScreen(
          title: l10n.golfAnalysis,
          bottomImagePaths: const [
            'assets/images/front.png',
            'assets/images/back.png',
            'assets/images/rside.png',
            'assets/images/lside.png',
            'assets/images/pdf_logo.png',
          ],
        ),
      },
    ];

    // 3. [운동] 데이터
    final exerciseCategories = exerciseService.getExerciseCategories();
    final List<Map<String, dynamic>> exerciseItems = exerciseCategories.map((category) {
      return {
        'image': category.imagePath,
        'label': category.name,
        'exerciseId': category.id,
        'isExerciseCategory': true,
      };
    }).toList();

    // 5. [스포츠 운동] 데이터
    final List<Map<String, dynamic>> sportsItems = [
      {
        'image': 'assets/images/golfpicture.png',
        'label': l10n.golfExercise,
        'type': 'sports',
        'exerciseId': 'golf_ex',
      },
    ];

    // 카테고리 목록
    final List<Map<String, dynamic>> categories = [
      {
        'icon': Icons.accessibility_new, // 정적검사
        'items': staticItems,
        'columns': 3
      },
      {
        'icon': Icons.directions_run, // 움직임검사
        'items': movementItems,
        'columns': 3
      },
      {
        'icon': Icons.fitness_center, // 운동
        'items': exerciseItems,
        'columns': 3
      },
      {
        'icon': Icons.sports_golf, // 스포츠운동
        'items': sportsItems,
        'columns': 3
      },
    ];

    final currentCategory = categories[_selectedCategoryIndex];
    final List<Map<String, dynamic>> currentGridItems = currentCategory['items'];
    final int currentCrossAxisCount = currentCategory['columns'];

    return Column(
      children: [
        _buildTopCategoryBar(categories),
        Expanded(
          child: _buildGridContent(currentGridItems, currentCrossAxisCount, l10n),
        ),
      ],
    );
  }

  Widget _buildTopCategoryBar(List<Map<String, dynamic>> categories) {
    final size = MediaQuery.of(context).size;
    final double tabBarHeight = size.height * 0.065;

    return Container(
      height: tabBarHeight,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey, width: 0.5)),
      ),
      child: Row(
        children: List.generate(categories.length, (index) {
          final bool isSelected = _selectedCategoryIndex == index;
          return Expanded(
            child: InkWell(
              onTap: () => setState(() => _selectedCategoryIndex = index),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      alignment: Alignment.center,
                      color: isSelected ? const Color(0xFF4B56D2) : Colors.transparent,
                      child: Icon(
                        categories[index]['icon'],
                        color: isSelected ? Colors.white : Colors.black54,
                        size: 28,
                      ),
                    ),
                  ),
                  if (index < categories.length - 1)
                    Container(width: 1, height: tabBarHeight * 0.4, color: Colors.grey[300]),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildGridContent(List<Map<String, dynamic>> gridItems, int crossAxisCount, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        itemCount: gridItems.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: crossAxisCount == 3 ? 0.8 : 0.85,
        ),
        itemBuilder: (context, index) {
          return _buildGridItem(context: context, item: gridItems[index], isSmall: crossAxisCount == 3, l10n: l10n);
        },
      ),
    );
  }

  Widget _buildGridItem({
    required BuildContext context,
    required Map<String, dynamic> item,
    required AppLocalizations l10n,
    bool isSmall = false
  }) {
    final analysisTypeKey = item['analysisTypeKey'] as String?;
    final isExerciseCategory = item['isExerciseCategory'] == true;
    final isBodyPart = item['type'] == 'bodyPart';
    final isSports = item['type'] == 'sports';
    final partKey = item['partKey'] as String?;

    return Column(
      children: [
        Expanded(
          child: InkWell(
            onTap: () {
              // 1. 신체 부위별 운동 (질환별 운동 탭)
              if (isBodyPart) {
                // (기존 코드 생략...)
                List<Map<String, String>> diseaseList = [];
               //나중에 여기에 추가 질환별운동
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BodyPartDiseaseScreen(
                      title: item['label'],
                      diseaseItems: diseaseList,
                    ),
                  ),
                );
              }
              // 2. 스포츠 운동
              else if (isSports) {
                // (기존 코드 생략...)
                final exerciseId = item['exerciseId'] as String;
                if (exerciseId.isNotEmpty) {
                  final exercises = ExerciseDataService().getExercisesForPattern(exerciseId);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ExerciseListScreen(
                        title: item['label'],
                        exercises: exercises,
                      ),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.contentPreparing)),
                  );
                }
              }
              // 3. 운동 카테고리 상세 이동
              else if (isExerciseCategory) {
                // (기존 코드 생략...)
                final exerciseId = item['exerciseId'] as String;
                final exercises = ExerciseDataService().getExercisesForPattern(exerciseId);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ExerciseListScreen(
                      title: item['label'],
                      exercises: exercises,
                    ),
                  ),
                );
              }
              // 4. 분석 화면 이동 (정적, 동적, 보행, 골프)
              else if (item.containsKey('screen')) {
                final screen = item['screen'] as Widget;

                if (screen is AnalysisScreen && analysisTypeKey != null) {
                  // 정적 분석
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChangeNotifierProvider(
                        create: (_) => AnalysisProvider(
                          analysisTitle: screen.title,
                          requiredViews: screen.bottomImagePaths
                              .where((path) => !path.contains('pdf_logo.png'))
                              .toList(),
                        ),
                        child: AnalysisScreen(
                          title: screen.title,
                          bottomImagePaths: screen.bottomImagePaths,
                          analysisTypeKey: analysisTypeKey,
                        ),
                      ),
                    ),
                  );
                }
                else if (screen is GaitAnalysisScreen || screen is GolfAnalysisScreen || screen is MovementAnalysisScreen) {
                  // 동적 분석 (보행, 골프, 움직임 통합)
                  final dynamic analysisScreen = screen;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChangeNotifierProvider(
                        create: (_) => MovementAnalysisProvider(
                          analysisTitle: analysisScreen.title,
                          requiredViews: (analysisScreen.bottomImagePaths as List<String>)
                              .where((path) => !path.contains('pdf_logo.png'))
                              .toList(),
                          // [중요] 운동 ID 설정
                          selectedExercise: screen is GolfAnalysisScreen
                              ? const Exercise(id: 'golf', name: '골프 스윙')
                              : (screen is MovementAnalysisScreen
                              ? const Exercise(id: 'movement', name: '움직임 분석') // 통합 ID 사용
                              : null),
                        ),
                        child: screen,
                      ),
                    ),
                  );
                }
                else {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
                }
              }
            },

            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20.0),
                border: Border.all(color: Colors.grey.shade200),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 3,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(12.0),
              child: Center(
                child: Image.asset(
                  item['image']!,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, color: Colors.grey),
                ),
              ),
            ),

          ),
        ),
        const SizedBox(height: 10),
        Text(
          ExerciseL10nHelper.translate(context, item['label']!),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: isSmall ? 11 : 13,
            color: Colors.black,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}