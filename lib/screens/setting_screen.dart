//lib/screens/setting_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:app_settings/app_settings.dart';
import 'package:hpe/l10n/app_localizations.dart';
import 'package:hpe/screens/app_settings_screen.dart';
import 'package:hpe/screens/counseling_screen.dart';
import 'package:hpe/screens/instruction_screen.dart';
import 'package:hpe/providers/subscription_provider.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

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
          // ... (구독 관리 섹션 유지) ...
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
          ListTile(
            title: Text(l10n.appSettingsTitle),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AppSettingsScreen()),
              );
            },
          ),
          const Divider(height: 1),
          ListTile(
            title: Text(l10n.deviceSettings),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              AppSettings.openAppSettings();
            },
          ),
          const Divider(height: 1),
          ListTile(
            title: Text(l10n.appInformation),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const InstructionScreen()),
              );
            },
          ),
          const Divider(height: 1),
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
}