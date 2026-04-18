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
  // Claude API 설정 캐시 (화면 진입 시 1회 로드)
  String? _claudeApiKey;
  String? _claudeProxyUrl;
  String? _claudeModel;
  bool _claudeConfigLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadClaudeConfig();
  }

  Future<void> _loadClaudeConfig() async {
    final key = await ClaudeApiConfig.getApiKey();
    final proxy = await ClaudeApiConfig.getProxyUrl();
    final model = await ClaudeApiConfig.getModel();
    if (mounted) {
      setState(() {
        _claudeApiKey = key;
        _claudeProxyUrl = proxy;
        _claudeModel = model;
        _claudeConfigLoaded = true;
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
    final bool claudeConfigured = (_claudeApiKey?.isNotEmpty == true) ||
        (_claudeProxyUrl?.isNotEmpty == true);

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
  // Claude AI 설정 섹션 (데스크톱 전용)
  // =========================================================================

  Widget _buildClaudeApiSection(BuildContext context, bool configured) {
    final statusColor = configured ? Colors.deepPurple : Colors.orange;
    final statusIcon = configured ? Icons.vpn_key : Icons.warning_amber_rounded;
    final statusText = configured ? 'Claude AI 설정됨' : 'Claude AI 미설정';
    final subtitleText = configured
        ? (_claudeProxyUrl?.isNotEmpty == true
            ? '서버 프록시 사용 중'
            : 'API 키 설정됨 (직접 연결)')
        : 'AI 임상 해석 기능을 사용하려면 API 키를 입력하세요.';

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
                  'Claude AI (자세분석 · SLS · 오버헤드스쿼트)',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          // 현재 상태 타일
          ListTile(
            leading: !_claudeConfigLoaded
                ? const SizedBox(
                    width: 24, height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2))
                : Icon(statusIcon, color: statusColor, size: 28),
            title: Text(
              statusText,
              style: TextStyle(
                  fontWeight: FontWeight.bold, color: statusColor),
            ),
            subtitle: Text(
              subtitleText,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            trailing: FilledButton.icon(
              icon: const Icon(Icons.edit, size: 16),
              label: const Text('설정'),
              style: FilledButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              ),
              onPressed: () => _openClaudeConfigDialog(context),
            ),
          ),
          // 모델 정보
          if (_claudeConfigLoaded && configured) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Text(
                '모델: ${(_claudeModel?.isEmpty == true || _claudeModel == null) ? ClaudeApiConfig.defaultModel : _claudeModel}',
                style: const TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Claude API 설정 다이얼로그.
  Future<void> _openClaudeConfigDialog(BuildContext context) async {
    final keyCtrl =
        TextEditingController(text: _claudeApiKey ?? '');
    final proxyCtrl =
        TextEditingController(text: _claudeProxyUrl ?? '');
    final modelCtrl =
        TextEditingController(text: _claudeModel ?? '');

    await showDialog<void>(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.auto_awesome, color: Colors.deepPurple, size: 20),
              SizedBox(width: 8),
              Text('Claude AI 설정'),
            ],
          ),
          content: SizedBox(
            width: 460,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // API 키 입력
                TextField(
                  controller: keyCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Anthropic API Key (sk-ant-…)',
                    hintText: '직접 API 키를 사용할 경우 입력',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.vpn_key_outlined),
                  ),
                  obscureText: true,
                ),
                const SizedBox(height: 12),
                // 프록시 URL
                TextField(
                  controller: proxyCtrl,
                  decoration: const InputDecoration(
                    labelText: '서버 프록시 URL (API 키 대신 사용)',
                    hintText: 'https://hpe-app.up.railway.app/api/llm/sls-proxy',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.cloud_outlined),
                  ),
                ),
                const SizedBox(height: 12),
                // 모델 선택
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
                // 안내 메시지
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
                      Text(
                        '💡 권장 방식',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '• API 키: Anthropic Console에서 발급 (개인 테스트용)\n'
                        '• 서버 프록시: 구독 서비스 배포 시 사용 (API 키 불필요)\n'
                        '• 두 값이 모두 있으면 서버 프록시 우선 사용',
                        style: TextStyle(fontSize: 11, color: Colors.blueGrey),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  '⚠️ API 키는 이 기기에만 로컬 저장됩니다.',
                  style: TextStyle(fontSize: 11, color: Colors.orange),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogCtx),
              child: const Text('취소'),
            ),
            // 초기화 버튼
            TextButton(
              onPressed: () async {
                await ClaudeApiConfig.setApiKey(null);
                await ClaudeApiConfig.setProxyUrl(null);
                await ClaudeApiConfig.setModel(null);
                if (dialogCtx.mounted) Navigator.pop(dialogCtx);
                await _loadClaudeConfig();
              },
              child: const Text('초기화', style: TextStyle(color: Colors.red)),
            ),
            FilledButton(
              onPressed: () async {
                await ClaudeApiConfig.setApiKey(keyCtrl.text.trim());
                await ClaudeApiConfig.setProxyUrl(proxyCtrl.text.trim());
                await ClaudeApiConfig.setModel(modelCtrl.text.trim());
                if (dialogCtx.mounted) Navigator.pop(dialogCtx);
                await _loadClaudeConfig(); // UI 갱신
              },
              child: const Text('저장'),
            ),
          ],
        );
      },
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