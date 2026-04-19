//lib/screens/setting_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/screens/counseling_screen.dart';
import 'package:hpe/providers/subscription_provider.dart';
import 'package:hpe/providers/license_provider.dart';
import 'package:hpe/services/server_connection_service.dart';
import 'package:hpe/services/sls/claude_api_service.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  // LLM 설정 캐시
  LlmProvider _llmProvider = LlmProvider.claude;
  String? _claudeApiKey;
  String? _claudeModel;
  String? _geminiApiKey;
  String? _geminiModel;
  String? _openAiApiKey;
  String? _openAiModel;
  bool _llmConfigLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadLlmConfig();
  }

  Future<void> _loadLlmConfig() async {
    final provider    = await ClaudeApiConfig.getProvider();
    final claudeKey   = await ClaudeApiConfig.getApiKey();
    final claudeModel = await ClaudeApiConfig.getModel();
    final geminiKey   = await ClaudeApiConfig.getGeminiApiKey();
    final geminiModel = await ClaudeApiConfig.getGeminiModel();
    final openAiKey   = await ClaudeApiConfig.getOpenAiApiKey();
    final openAiModel = await ClaudeApiConfig.getOpenAiModel();
    if (mounted) {
      setState(() {
        _llmProvider    = provider;
        _claudeApiKey   = claudeKey;
        _claudeModel    = claudeModel;
        _geminiApiKey   = geminiKey;
        _geminiModel    = geminiModel;
        _openAiApiKey   = openAiKey;
        _openAiModel    = openAiModel;
        _llmConfigLoaded = true;
      });
    }
  }


  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final subscriptionProvider = Provider.of<SubscriptionProvider>(context);
    final isPro = subscriptionProvider.isProUser;
    final isDesktop = Platform.isWindows || Platform.isMacOS || Platform.isLinux;
    final bool claudeConfigured = switch (_llmProvider) {
      LlmProvider.claude => _claudeApiKey?.isNotEmpty == true,
      LlmProvider.gemini => _geminiApiKey?.isNotEmpty == true,
      LlmProvider.openai => _openAiApiKey?.isNotEmpty == true,
    };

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
          l10n.settingsScreenTitle,
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        children: [
          // 구독 관리 섹션 (데스크톱에서는 숨김)
          if (!isDesktop) ...[
          Container(
            color: Colors.grey[50],
            child: Column(
              children: [
                ListTile(
                  leading: Icon(
                    isPro ? Icons.verified : Icons.account_circle_outlined,
                    color: isPro ? Colors.deepPurple : Colors.grey,
                    size: 28,
                  ),
                  title: Text(
                    isPro ? l10n.subscriptionActive : "무료 회원",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isPro ? Colors.deepPurple : Colors.black87,
                    ),
                  ),
                  subtitle: isPro
                      ? null
                      : const Text("모든 기능을 이용하려면 구독하세요.", style: TextStyle(fontSize: 12, color: Colors.grey)),
                  trailing: isPro
                      ? null
                      : TextButton(
                    onPressed: () => subscriptionProvider.showPaywall(),
                    child: Text(
                      l10n.subscribeNow,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.restore, color: Colors.blueGrey),
                  title: Text(l10n.restorePurchase),
                  trailing: subscriptionProvider.isLoading
                      ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () async {
                    await subscriptionProvider.restore();
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(subscriptionProvider.isProUser
                              ? l10n.subscriptionActive
                              : "구매 복원 완료"),
                        ),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          ],
          // 라이선스 관리 섹션 (데스크톱 전용)
          if (isDesktop) ...[
            _buildLicenseSection(context, l10n),
            const Divider(height: 1),
            // Claude AI 설정 섹션 (데스크톱 전용)
            _buildClaudeApiSection(context, claudeConfigured),
            const Divider(height: 1),
          ],
          ListTile(
            title: Text(l10n.consultation),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CounselingScreen()),
              );
            },
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.video_library, color: Colors.red),
            title: Text(l10n.officialYoutube),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              _launchUrl('https://www.youtube.com/channel/UC_pGOK2xClnPE9iaR1xniBw');
            },
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined),
            title: Text(l10n.privacyPolicy),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              _launchUrl('https://dull-beak-505.notion.site/HPE-Privacy-Policy-2dd087867bf78094ba29e15a6a7d14f3?source=copy_link');
            },
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.description_outlined),
            title: Text(l10n.termsConditions),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              _launchUrl('https://dull-beak-505.notion.site/Terms-Conditions-2e6087867bf78085b3fedfd0f3407b19?source=copy_link');
            },
          ),
          const Divider(height: 1),
        ],
      ),
    );
  }

  // =========================================================================
  // AI 설정 섹션 (Claude / Gemini 통합, 데스크톱 전용)
  // =========================================================================

  Widget _buildClaudeApiSection(BuildContext context, bool configured) {
    final statusColor = configured ? Colors.deepPurple : Colors.orange;
    final statusIcon  = configured ? Icons.vpn_key : Icons.warning_amber_rounded;

    final (statusText, subtitleText, modelText) = switch (_llmProvider) {
      LlmProvider.gemini => (
        configured ? 'Gemini AI 설정됨' : 'Gemini AI 미설정',
        configured ? 'Google Gemini API 키 설정됨' : 'AI 임상 해석 기능을 사용하려면 Gemini API 키를 입력하세요.',
        _geminiModel?.isNotEmpty == true ? _geminiModel! : ClaudeApiConfig.defaultGeminiModel,
      ),
      LlmProvider.openai => (
        configured ? 'OpenAI 설정됨' : 'OpenAI 미설정',
        configured ? 'OpenAI API 키 설정됨' : 'AI 임상 해석 기능을 사용하려면 OpenAI API 키를 입력하세요.',
        _openAiModel?.isNotEmpty == true ? _openAiModel! : ClaudeApiConfig.defaultOpenAiModel,
      ),
      LlmProvider.claude => (
        configured ? 'Claude AI 설정됨' : 'Claude AI 미설정',
        configured
            ? 'Anthropic API 키 설정됨'
            : 'AI 임상 해석 기능을 사용하려면 API 키를 입력하세요.',
        _claudeModel?.isNotEmpty == true ? _claudeModel! : ClaudeApiConfig.defaultModel,
      ),
    };

    return Container(
      color: Colors.grey[50],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 섹션 헤더
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
            child: Row(
              children: [
                const Icon(Icons.auto_awesome, size: 14, color: Colors.deepPurple),
                const SizedBox(width: 6),
                Text(
                  'AI 임상 해석 (자세분석 · SLS · 오버헤드스쿼트)',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600], fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          // 프로바이더 선택 — 3개 버튼
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Row(
              children: [
                const Text('AI 제공사:', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                const SizedBox(width: 12),
                SegmentedButton<LlmProvider>(
                  segments: const [
                    ButtonSegment(
                      value: LlmProvider.claude,
                      label: Text('Claude'),
                      icon: Icon(Icons.psychology, size: 15),
                    ),
                    ButtonSegment(
                      value: LlmProvider.gemini,
                      label: Text('Gemini'),
                      icon: Icon(Icons.auto_awesome, size: 15),
                    ),
                    ButtonSegment(
                      value: LlmProvider.openai,
                      label: Text('OpenAI'),
                      icon: Icon(Icons.smart_toy, size: 15),
                    ),
                  ],
                  selected: {_llmProvider},
                  onSelectionChanged: (s) async {
                    await ClaudeApiConfig.setProvider(s.first);
                    await _loadLlmConfig();
                  },
                  style: const ButtonStyle(
                    visualDensity: VisualDensity.compact,
                  ),
                ),
              ],
            ),
          ),
          // 현재 상태 타일
          ListTile(
            leading: !_llmConfigLoaded
                ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))
                : Icon(statusIcon, color: statusColor, size: 28),
            title: Text(statusText,
                style: TextStyle(fontWeight: FontWeight.bold, color: statusColor)),
            subtitle: Text(subtitleText,
                style: const TextStyle(fontSize: 12, color: Colors.grey)),
            trailing: FilledButton.icon(
              icon: const Icon(Icons.edit, size: 16),
              label: const Text('설정'),
              style: FilledButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              ),
              onPressed: () => _openLlmConfigDialog(context),
            ),
          ),
          // 모델 정보
          if (_llmConfigLoaded && configured)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Text('모델: $modelText',
                  style: const TextStyle(fontSize: 11, color: Colors.grey)),
            ),
        ],
      ),
    );
  }

  /// LLM 설정 다이얼로그 (Claude / Gemini / OpenAI 공통).
  Future<void> _openLlmConfigDialog(BuildContext context) async {
    // 컨트롤러
    final claudeKeyCtrl   = TextEditingController(text: _claudeApiKey   ?? '');
    final claudeModelCtrl = TextEditingController(text: _claudeModel    ?? '');
    final geminiKeyCtrl   = TextEditingController(text: _geminiApiKey   ?? '');
    final geminiModelCtrl = TextEditingController(text: _geminiModel    ?? '');
    final openAiKeyCtrl   = TextEditingController(text: _openAiApiKey   ?? '');
    final openAiModelCtrl = TextEditingController(text: _openAiModel    ?? '');

    final (dialogTitle, dialogIcon, dialogContent) = switch (_llmProvider) {
      LlmProvider.gemini => (
        'Gemini AI 설정',
        Icons.auto_awesome,
        _buildGeminiFields(geminiKeyCtrl, geminiModelCtrl),
      ),
      LlmProvider.openai => (
        'OpenAI 설정',
        Icons.smart_toy,
        _buildOpenAiFields(openAiKeyCtrl, openAiModelCtrl),
      ),
      LlmProvider.claude => (
        'Claude AI 설정',
        Icons.psychology,
        _buildClaudeFields(claudeKeyCtrl, claudeModelCtrl),
      ),
    };

    await showDialog<void>(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(dialogIcon, color: Colors.deepPurple, size: 20),
              const SizedBox(width: 8),
              Text(dialogTitle),
            ],
          ),
          content: SizedBox(width: 460, child: dialogContent),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogCtx),
              child: const Text('취소'),
            ),
            TextButton(
              onPressed: () async {
                await ClaudeApiConfig.resetAll();
                await ClaudeApiConfig.setProvider(_llmProvider);
                if (dialogCtx.mounted) Navigator.pop(dialogCtx);
                await _loadLlmConfig();
              },
              child: const Text('초기화', style: TextStyle(color: Colors.red)),
            ),
            FilledButton(
              onPressed: () async {
                switch (_llmProvider) {
                  case LlmProvider.gemini:
                    await ClaudeApiConfig.setGeminiApiKey(geminiKeyCtrl.text.trim());
                    await ClaudeApiConfig.setGeminiModel(geminiModelCtrl.text.trim());
                  case LlmProvider.openai:
                    await ClaudeApiConfig.setOpenAiApiKey(openAiKeyCtrl.text.trim());
                    await ClaudeApiConfig.setOpenAiModel(openAiModelCtrl.text.trim());
                  case LlmProvider.claude:
                    await ClaudeApiConfig.setApiKey(claudeKeyCtrl.text.trim());
                    await ClaudeApiConfig.setModel(claudeModelCtrl.text.trim());
                }
                if (dialogCtx.mounted) Navigator.pop(dialogCtx);
                await _loadLlmConfig();
              },
              child: const Text('저장'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildGeminiFields(
    TextEditingController keyCtrl,
    TextEditingController modelCtrl,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: keyCtrl,
          decoration: const InputDecoration(
            labelText: 'Google Gemini API Key (AIza…)',
            hintText: 'Google AI Studio에서 발급',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.vpn_key_outlined),
          ),
          obscureText: true,
        ),
        const SizedBox(height: 12),
        TextField(
          controller: modelCtrl,
          decoration: InputDecoration(
            labelText: '모델 (비워두면 기본값 사용)',
            hintText: ClaudeApiConfig.defaultGeminiModel,
            border: const OutlineInputBorder(),
            prefixIcon: const Icon(Icons.model_training_outlined),
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.blue.shade200),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('💡 Gemini API 키 발급',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              SizedBox(height: 4),
              Text(
                '• aistudio.google.com → Get API Key\n'
                '• 기본 모델: gemini-1.5-pro\n'
                '• 무료 티어: 분당 15회 요청 가능',
                style: TextStyle(fontSize: 11, color: Colors.blueGrey),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Text('⚠️ API 키는 이 기기에만 로컬 저장됩니다.',
            style: TextStyle(fontSize: 11, color: Colors.orange)),
      ],
    );
  }

  Widget _buildOpenAiFields(
    TextEditingController keyCtrl,
    TextEditingController modelCtrl,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: keyCtrl,
          decoration: const InputDecoration(
            labelText: 'OpenAI API Key (sk-…)',
            hintText: 'OpenAI Platform에서 발급',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.vpn_key_outlined),
          ),
          obscureText: true,
        ),
        const SizedBox(height: 12),
        TextField(
          controller: modelCtrl,
          decoration: InputDecoration(
            labelText: '모델 (비워두면 기본값 사용)',
            hintText: ClaudeApiConfig.defaultOpenAiModel,
            border: const OutlineInputBorder(),
            prefixIcon: const Icon(Icons.model_training_outlined),
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.green.shade200),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('💡 OpenAI API 키 발급 및 권장 모델',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              SizedBox(height: 4),
              Text(
                '• platform.openai.com → API Keys → Create new secret key\n'
                '• gpt-4o-mini  : 가성비 최고 (기본값, 빠르고 저렴)\n'
                '• gpt-4o       : 정확도 높음 (비용 약 20배)\n'
                '• gpt-4-turbo  : 긴 컨텍스트 지원\n'
                '• 무료 크레딧: 신규 계정 \$5 제공',
                style: TextStyle(fontSize: 11, color: Colors.green),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Text('⚠️ API 키는 이 기기에만 로컬 저장됩니다.',
            style: TextStyle(fontSize: 11, color: Colors.orange)),
      ],
    );
  }

  Widget _buildClaudeFields(
    TextEditingController keyCtrl,
    TextEditingController modelCtrl,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: keyCtrl,
          decoration: const InputDecoration(
            labelText: 'Anthropic API Key (sk-ant-…)',
            hintText: 'Anthropic Console에서 발급',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.vpn_key_outlined),
          ),
          obscureText: true,
        ),
        const SizedBox(height: 12),
        TextField(
          controller: modelCtrl,
          decoration: InputDecoration(
            labelText: '모델 (비워두면 기본값 사용)',
            hintText: ClaudeApiConfig.defaultModel,
            border: const OutlineInputBorder(),
            prefixIcon: const Icon(Icons.model_training_outlined),
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.blue.shade200),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('💡 Claude API 키 발급',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              SizedBox(height: 4),
              Text(
                '• console.anthropic.com → API Keys → Create Key\n'
                '• claude-haiku-4-5  : 빠르고 저렴 (기본값)\n'
                '• claude-sonnet-4-5 : 정확도 높음',
                style: TextStyle(fontSize: 11, color: Colors.blueGrey),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Text('⚠️ API 키는 이 기기에만 로컬 저장됩니다.',
            style: TextStyle(fontSize: 11, color: Colors.orange)),
      ],
    );
  }

  /// 데스크톱 라이선스 관리 섹션
  Widget _buildLicenseSection(BuildContext context, AppLocalizations l10n) {
    final licenseProvider = Provider.of<LicenseProvider>(context);
    final isTrial = licenseProvider.isTrial;
    final planName = licenseProvider.planDisplayName;

    return Container(
      color: Colors.grey[50],
      child: Column(
        children: [
          ListTile(
            leading: Icon(
              isTrial ? Icons.timer : Icons.verified,
              color: isTrial ? Colors.orange : Colors.deepPurple,
              size: 28,
            ),
            title: Text(
              isTrial
                  ? '${l10n.licenseTrialActive} (${licenseProvider.trialDaysRemaining}${l10n.licenseDaysLeft})'
                  : l10n.licenseActive,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isTrial ? Colors.orange[800] : Colors.deepPurple,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${l10n.licensePlan}: $planName',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                if (licenseProvider.userEmail != null)
                  Text(
                    licenseProvider.userEmail!,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.open_in_browser, color: Colors.blueGrey),
            title: Text(l10n.licenseManage),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              _launchUrl('https://hpe-app.up.railway.app/account');
            },
          ),
          // AI 서버 상태 표시
          Consumer<ServerConnectionService>(
            builder: (context, server, _) {
              // 3가지 상태: 연결 안 됨 / 연결됨+모델 없음 / 정상
              final IconData icon;
              final Color iconColor;
              final String statusText;
              final String subtitleText;

              if (!server.isConnected) {
                icon = Icons.error_outline;
                iconColor = Colors.red;
                statusText = 'AI 서버 상태: 연결 안 됨';
                subtitleText = '백신 차단 또는 서버 미실행';
              } else if (!server.modelLoaded) {
                icon = Icons.warning_amber_rounded;
                iconColor = Colors.orange;
                statusText = 'AI 서버 상태: 모델 누락';
                subtitleText = '서버 실행 중이지만 모델 파일을 찾을 수 없습니다.\n경로: ${server.modelPath}';
              } else {
                icon = Icons.check_circle;
                iconColor = Colors.green;
                statusText = 'AI 서버 상태: 정상';
                subtitleText = '연결됨 (${server.serverUrl})';
              }

              return ListTile(
                leading: Icon(icon, color: iconColor),
                title: Text(
                  statusText,
                  style: TextStyle(
                    color: iconColor.withValues(alpha: 0.9),
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                subtitle: Text(
                  subtitleText,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
                trailing: (server.isConnected && server.modelLoaded)
                    ? null
                    : TextButton(
                        onPressed: () async {
                          await server.startHealthCheck();
                          if (context.mounted) {
                            final msg = server.isConnected
                                ? (server.modelLoaded
                                    ? 'AI 서버 정상 연결!'
                                    : 'AI 서버 연결됨, 모델 파일 누락. hpe-server를 재설치해주세요.')
                                : 'AI 서버 연결 실패. hpe-server 폴더를 백신 예외에 추가해주세요.';
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(msg)),
                            );
                          }
                        },
                        child: const Text('재시도'),
                      ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: Text(
              l10n.licenseLogout,
              style: const TextStyle(color: Colors.red),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: Text(l10n.licenseLogout),
                  content: Text(l10n.licenseLogoutConfirm),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx, false),
                      child: Text(l10n.cancel),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(ctx, true),
                      child: Text(
                        l10n.licenseLogout,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
              if (confirm == true) {
                await licenseProvider.logout();
              }
            },
          ),
        ],
      ),
    );
  }
}