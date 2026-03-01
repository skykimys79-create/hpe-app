// [New Modified] Refactored to include checkbox and structured layout
// [Modified] Added SafeArea to bottom container to prevent overlap with system navigation bar
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'main_screen.dart';

class InstructionScreen extends StatefulWidget {
  const InstructionScreen({super.key});

  @override
  State<InstructionScreen> createState() => _InstructionScreenState();
}

class _InstructionScreenState extends State<InstructionScreen> {
  bool _doNotShowAgain = false;

  Future<void> _onConfirm() async {
    if (_doNotShowAgain) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('seen_instruction', true);
    }

    if (!mounted) return;

    // 메인 화면으로 이동 (뒤로 가기 방지)
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const MainScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.instructionDisclaimerTitle),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- 1. 중요 면책 조항 섹션 ---
                  _buildSectionHeader(theme, l10n.instructionDisclaimerTitle),
                  const SizedBox(height: 10),
                  _buildSubsection(theme, l10n.instructionDisclaimerMedicalTitle, l10n.instructionDisclaimerMedical1 + "\n" + l10n.instructionDisclaimerMedical2 + "\n" + l10n.instructionDisclaimerMedical3),
                  _buildSubsection(theme, l10n.instructionDisclaimerTechnicalTitle, l10n.instructionDisclaimerTechnical1 + "\n" + l10n.instructionDisclaimerTechnical2),
                  _buildSubsection(theme, l10n.instructionDisclaimerExerciseTitle, l10n.instructionDisclaimerExercise1 + "\n" + l10n.instructionDisclaimerExercise2),
                  _buildSubsection(theme, l10n.instructionDisclaimerSupportTitle, l10n.instructionDisclaimerSupportDesc),

                  const Divider(height: 40, thickness: 2),

                  // --- 2. 정확한 분석을 위한 주의사항 섹션 ---
                  _buildSectionHeader(theme, l10n.instructionPrecautionsTitle),
                  const SizedBox(height: 10),
                  Text(
                    l10n.instructionPrecautionsIntro,
                    style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 15),
                  _buildListItem(l10n.instructionPrecautionsClothing),
                  _buildListItem(l10n.instructionPrecautionsBackground),
                  _buildListItem(l10n.instructionPrecautionsLighting),
                  _buildListItem(l10n.instructionPrecautionsPose),
                  _buildListItem(l10n.instructionPrecautionsAngle),
                  _buildListItem(l10n.instructionPrecautionsFullBody),
                  const SizedBox(height: 10),

                  // [중요] 랜드마크 보정 경고 (빨간색 강조)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.redAccent),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.warning_amber_rounded, color: Colors.red, size: 24),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            l10n.instructionPrecaution7, // arb 파일에 추가한 키 사용
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.red[900],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(l10n.instructionOutro, style: theme.textTheme.bodySmall),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),

          // --- 하단 버튼 영역 ---
          // [Modified] SafeArea를 적용하여 시스템 네비게이션 바와 겹치지 않도록 수정
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: SafeArea(
              top: false, // 상단은 영향받지 않도록 설정
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // 다시 보지 않기 체크박스
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Checkbox(
                          value: _doNotShowAgain,
                          onChanged: (value) {
                            setState(() {
                              _doNotShowAgain = value ?? false;
                            });
                          },
                        ),
                        Text(l10n.actionDoNotShowAgain),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // 시작하기 버튼
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _onConfirm,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.primaryColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          l10n.actionConfirmStart,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ),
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

  Widget _buildSectionHeader(ThemeData theme, String title) {
    return Text(
      title,
      style: theme.textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.bold,
        color: theme.primaryColor,
      ),
    );
  }

  Widget _buildSubsection(ThemeData theme, String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            content,
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildListItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}