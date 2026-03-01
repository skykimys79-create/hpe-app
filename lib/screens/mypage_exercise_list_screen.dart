// lib/screens/mypage_exercise_list_screen.dart
import 'package:flutter/material.dart';
import 'package:hpe/screens/mypage_screen.dart'; // 기존 mypage_screen을 상세 화면으로 사용
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hpe/l10n/app_localizations.dart'; // 다국어 지원 (l10n)
import 'package:hpe/widgets/premium_guard.dart'; // [New Added] PremiumGuard import

class MypageExerciseListScreen extends StatefulWidget {
  const MypageExerciseListScreen({super.key});

  @override
  State<MypageExerciseListScreen> createState() =>
      _MypageExerciseListScreenState();
}

class _MypageExerciseListScreenState extends State<MypageExerciseListScreen> {
  List<String> _exerciseLists = [];
  static const String listsKey = 'myExerciseLists';

  @override
  void initState() {
    super.initState();
    _loadLists();
  }

  // 화면이 다시 나타날 때 목록을 새로고침 (예: 상세 화면에서 돌아왔을 때)
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadLists();
  }

  Future<void> _loadLists() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() {
        _exerciseLists = prefs.getStringList(listsKey) ?? [];
      });
    }
  }

  Future<void> _saveLists() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(listsKey, _exerciseLists);
  }

  Future<void> _addList(AppLocalizations l10n) async {
    final TextEditingController nameController = TextEditingController();
    final String? listName = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.mypage), // "마이페이지" (임시) - "새 목록"이 적절
        content: TextField(
          controller: nameController,
          autofocus: true,
          decoration: InputDecoration(hintText: l10n.nameLabel), // "이름" (임시) - "목록 이름"이 적절
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.cancel), // "취소"
          ),
          TextButton(
            onPressed: () {
              if (nameController.text.isNotEmpty) {
                Navigator.of(context).pop(nameController.text);
              }
            },
            child: Text(l10n.confirm), // "확인" (임시) - "추가"가 적절
          ),
        ],
      ),
    );

    if (listName != null && listName.isNotEmpty && mounted) {
      if (_exerciseLists.contains(listName)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.exerciseAlreadyAdded)), // "이미 추가된 운동입니다." (임시) - "이미 존재하는 목록입니다."가 적절
        );
        return;
      }
      setState(() {
        _exerciseLists.add(listName);
      });
      await _saveLists();
    }
  }

  Future<void> _deleteList(String listName, int index, AppLocalizations l10n) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.delete), // "삭제"
        content: Text('"$listName" ${l10n.deleteConfirmationMessage(1)}'), // "'listName' 1개의 리포트를 삭제하시겠습니까?" (임시)
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel), // "취소"
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.delete), // "삭제"
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      final prefs = await SharedPreferences.getInstance();
      // 이 목록에 포함된 운동 데이터도 삭제
      await prefs.remove('myExercises_$listName');

      setState(() {
        _exerciseLists.removeAt(index);
      });
      // 목록의 목록을 다시 저장
      await _saveLists();
    }
  }

  void _navigateToList(String listName) {
    Navigator.push(
      context,
      MaterialPageRoute(
        // MypageScreen (기존 마이페이지)을 상세 화면으로 재활용
        builder: (context) => MypageScreen(listName: listName),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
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
            // MainScreen에 의해 관리되므로, 홈 탭으로 이동하는 로직은 MainScreen이 담당
            // 여기서는 popUntil을 사용하여 홈으로 이동
            Navigator.popUntil(context, (route) => route.isFirst);
          },
        ),
        title: Text(
          l10n.mypageExerciseTitle, // "마이페이지 운동"
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: _exerciseLists.isEmpty
          ? Center(
        child: Text(l10n.addExercisePrompt), // "운동을 추가해주세요." (임시)
      )
          : ListView.separated(
        padding: const EdgeInsets.all(16.0),
        itemCount: _exerciseLists.length,
        itemBuilder: (context, index) {
          final listName = _exerciseLists[index];

          // [New Modified] PremiumGuard로 리스트 항목 감싸기
          // isFreeFeature: false로 설정하여 구독하지 않은 경우 클릭 시 Paywall이 뜨도록 잠금 처리
          return PremiumGuard(
            isFreeFeature: false,
            child: ListTile(
              leading: const Icon(Icons.list_alt, color: Colors.deepPurple),
              title: Text(listName),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => _navigateToList(listName),
              onLongPress: () => _deleteList(listName, index, l10n),
            ),
          );
        },
        separatorBuilder: (context, index) => const Divider(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addList(l10n),
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}