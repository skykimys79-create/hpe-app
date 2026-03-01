// lib/screens/mypage_screen.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hpe/models/exercise_model.dart';
import 'package:hpe/screens/exercise_detail_screen.dart';
import 'package:hpe/services/exercise_data_service.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hpe/utils/exercise_l10n_helper.dart';
import 'package:hpe/widgets/premium_guard.dart';
import 'package:hpe/screens/diy_exercise_creation_screen.dart';
import 'package:hpe/providers/subscription_provider.dart';

class MypageScreen extends StatefulWidget {
  final String listName;

  const MypageScreen({super.key, required this.listName});

  @override
  State<MypageScreen> createState() => MypageScreenState();
}

class MypageScreenState extends State<MypageScreen> {
  List<Exercise> _myExercises = [];
  List<Exercise> _allExercises = [];
  final ExerciseDataService _exerciseDataService = ExerciseDataService();
  final TextEditingController _searchController = TextEditingController();

  List<Exercise> _searchResults = [];
  bool _isLoading = true;

  late final String myExercisesKey;

  @override
  void initState() {
    super.initState();
    myExercisesKey = 'myExercises_${widget.listName}';
    _initializeData();
  }

  Future<void> refreshData() async {
    await _loadMyExercises();
  }

  Future<void> _initializeData() async {
    if (mounted) {
      setState(() => _isLoading = true);
    }
    _loadAllExercises();
    await _loadMyExercises();
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  void _loadAllExercises() {
    final List<String> allCategoryKeys = ['_searchable'];

    List<Exercise> tempAllList = [];
    for (var key in allCategoryKeys) {
      tempAllList.addAll(_exerciseDataService.getExercisesForPattern(key));
    }

    final ids = <String>{};
    final uniqueList = <Exercise>[];
    for (var ex in tempAllList) {
      if (ids.add(ex.id)) {
        uniqueList.add(ex);
      }
    }

    _allExercises = uniqueList;
    _allExercises.sort((a, b) => a.name.compareTo(b.name));
  }

  Future<void> _loadMyExercises() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> savedExercisesJson =
        prefs.getStringList(myExercisesKey) ?? [];

    if (savedExercisesJson.isNotEmpty) {
      List<Exercise> loadedList = [];
      for (String jsonString in savedExercisesJson) {
        try {
          final Map<String, dynamic> exerciseMap = jsonDecode(jsonString);

          if (exerciseMap['isCustom'] == true) {
            loadedList.add(Exercise.fromJson(exerciseMap));
          } else {
            final exerciseId = exerciseMap['id'];
            final exercise = _allExercises.firstWhere(
                    (ex) => ex.id == exerciseId,
                orElse: () =>
                const Exercise(id: 'unknown', name: 'Unknown Exercise'));

            if (exercise.id != 'unknown') {
              loadedList.add(exercise);
            }
          }
        } catch (e) {
          debugPrint("운동 JSON 디코딩 오류: $e");
        }
      }
      if (mounted) {
        setState(() {
          _myExercises = loadedList;
        });
      }
    } else {
      if (mounted) {
        setState(() {
          _myExercises = [];
        });
      }
    }
  }

  Future<void> _saveMyExercises() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> exercisesJson = _myExercises
        .map((exercise) => jsonEncode(exercise.toJson()))
        .toList();
    await prefs.setStringList(myExercisesKey, exercisesJson);
  }

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (oldIndex < newIndex) {
        newIndex -= 1;
      }
      final Exercise item = _myExercises.removeAt(oldIndex);
      _myExercises.insert(newIndex, item);
    });
    _saveMyExercises();
  }

  void _searchExercises(String query) {
    if (query.isEmpty) {
      if (mounted) {
        setState(() => _searchResults = []);
      }
      return;
    }
    if (mounted) {
      setState(() {
        _searchResults = _allExercises.where((ex) {
          final translatedName = ExerciseL10nHelper.translate(context, ex.name);
          return translatedName.toLowerCase().contains(query.toLowerCase());
        }).toList();
      });
    }
  }

  void _addExercise(Exercise exercise) {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;

    if (!_myExercises.any((ex) => ex.id == exercise.id)) {
      if (mounted) {
        setState(() {
          _myExercises.add(exercise);
          _searchController.clear();
          _searchResults = [];
        });
      }
      _saveMyExercises();
      FocusScope.of(context).unfocus();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.exerciseAlreadyAdded)),
      );
    }
  }

  void _navigateAndCreateDIYExercise() async {
    final Exercise? newExercise = await Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => const DiyExerciseCreationScreen()),
    );

    if (newExercise != null && mounted) {
      setState(() {
        _myExercises.add(newExercise);
      });
      await _saveMyExercises();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${newExercise.name}이(가) 추가되었습니다.')),
        );
      }
    }
  }

  // [신규] 운동 수정 로직
  void _editExercise(Exercise exerciseToEdit) async {
    final Exercise? updatedExercise = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            DiyExerciseCreationScreen(exerciseToEdit: exerciseToEdit),
      ),
    );

    if (updatedExercise != null && mounted) {
      setState(() {
        final index =
        _myExercises.indexWhere((ex) => ex.id == exerciseToEdit.id);
        if (index != -1) {
          _myExercises[index] = updatedExercise; // 리스트 업데이트
        }
      });
      await _saveMyExercises(); // 저장
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('운동이 수정되었습니다.')),
      );
    }
  }

  void _removeExercise(String exerciseId) {
    if (mounted) {
      setState(() {
        _myExercises.removeWhere((ex) => ex.id == exerciseId);
      });
    }
    _saveMyExercises();
  }

  void _navigateToExercise(int index) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ExerciseDetailScreen(
          exerciseList: _myExercises,
          currentIndex: index,
        ),
      ),
    );
    if (mounted) {
      await _loadMyExercises();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final subscriptionProvider = Provider.of<SubscriptionProvider>(context);
    final isPro = subscriptionProvider.isProUser;

    final double keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double bottomPadding = MediaQuery.of(context).padding.bottom;
    final double searchListMaxHeight = (screenHeight * 0.3).clamp(0.0, 200.0);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1.0,
        leading: IconButton(
          padding: EdgeInsets.zero,
          icon: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Image.asset(
              'assets/images/logo.png',
              fit: BoxFit.contain,
            ),
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          widget.listName,
          style:
          const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),

      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 10.0),
        child: FloatingActionButton(
          onPressed: () {
            if (isPro) {
              _navigateAndCreateDIYExercise();
            } else {
              subscriptionProvider.showPaywall();
            }
          },
          backgroundColor: isPro ? Colors.deepPurple : Colors.grey,
          heroTag: 'add_diy_exercise',
          tooltip: isPro ? '나만의 운동 만들기' : 'Premium 구독 필요',
          child: Icon(isPro ? Icons.add : Icons.lock, color: Colors.white),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _myExercises.isEmpty
          ? Center(child: Text(l10n.addExercisePrompt))
          : PremiumGuard(
        isFreeFeature: false, // [New Modified] 구독 만료 시 목록 잠금 처리
        child: ReorderableListView.builder(
          padding: EdgeInsets.only(
            left: 16.0,
            right: 16.0,
            top: 16.0,
            bottom: keyboardHeight + 20,
          ),
          itemCount: _myExercises.length,
          onReorder: _onReorder,
          itemBuilder: (context, index) {
            final exercise = _myExercises[index];
            final displayName = exercise.isCustom
                ? exercise.name
                : ExerciseL10nHelper.translate(context, exercise.name);

            return Container(
              key: ValueKey(exercise.id),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(
                    bottom: BorderSide(color: Colors.grey, width: 0.5)),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                    exercise.isCustom
                        ? Icons.videocam
                        : Icons.fitness_center,
                    color: Colors.deepPurple),
                title: Text(displayName),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // [신규] 커스텀 운동일 경우 수정(연필) 버튼 표시
                    if (exercise.isCustom)
                      IconButton(
                        icon: const Icon(Icons.edit,
                            color: Colors.blueAccent),
                        onPressed: () => _editExercise(exercise),
                        tooltip: "수정",
                      ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline,
                          color: Colors.redAccent),
                      onPressed: () => _removeExercise(exercise.id),
                    ),
                    ReorderableDragStartListener(
                      index: index,
                      child: const Padding(
                        padding: EdgeInsets.only(left: 8.0, right: 8.0),
                        child:
                        Icon(Icons.drag_handle, color: Colors.grey),
                      ),
                    ),
                  ],
                ),
                onTap: () => _navigateToExercise(index),
              ),
            );
          },
        ),
      ),

      bottomNavigationBar: Container(
        padding: EdgeInsets.only(bottom: bottomPadding),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12.0, 12.0, 12.0, 8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PremiumGuard(
                isFreeFeature: false,
                child: TextField(
                  controller: _searchController,
                  onChanged: _searchExercises,
                  decoration: InputDecoration(
                    hintText: l10n.searchExerciseHint,
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.0),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: const Color(0xFFEEEEEE),
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 0, horizontal: 20),
                  ),
                ),
              ),

              if (_searchResults.isNotEmpty)
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: searchListMaxHeight,
                  ),
                  child: Material(
                    color: Colors.white,
                    elevation: 4.0,
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: _searchResults.length,
                      itemBuilder: (context, index) {
                        final exercise = _searchResults[index];
                        final displayName =
                        ExerciseL10nHelper.translate(context, exercise.name);

                        return ListTile(
                          dense: true,
                          title: Text(displayName),
                          onTap: () => _addExercise(exercise),
                        );
                      },
                    ),
                  ),
                ),
              SizedBox(height: keyboardHeight),
            ],
          ),
        ),
      ),
    );
  }
}