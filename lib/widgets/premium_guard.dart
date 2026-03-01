// lib/widgets/premium_guard.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hpe/providers/subscription_provider.dart';

class PremiumGuard extends StatelessWidget {
  final Widget child;
  final bool isFreeFeature; // 무료도 허용되는 기능이면 true

  const PremiumGuard({
    super.key,
    required this.child,
    this.isFreeFeature = false,
  });

  @override
  Widget build(BuildContext context) {
    final subscriptionProvider = Provider.of<SubscriptionProvider>(context);
    final isPro = subscriptionProvider.isProUser;

    // 프리미엄 유저이거나, 무료 허용 기능이면 원래 위젯 그대로 표시
    if (isPro || isFreeFeature) {
      return child;
    }

    // 무료 유저이고 유료 기능인 경우:
    // 터치 이벤트를 가로채서 Paywall을 띄우고, 시각적으로 잠금 표시(Opacity + Icon)
    return GestureDetector(
      onTap: () {
        subscriptionProvider.showPaywall();
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 원본 위젯을 흐릿하게 표시
          Opacity(
            opacity: 0.3,
            child: AbsorbPointer(child: child), // 내부 버튼 클릭 방지
          ),
          // 자물쇠 아이콘 오버레이
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.black54,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.lock,
              color: Colors.white,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }
}