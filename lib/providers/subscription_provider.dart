// lib/providers/subscription_provider.dart

import 'package:flutter/material.dart';
import 'package:hpe/services/subscription_service.dart';

class SubscriptionProvider with ChangeNotifier {
  bool _isProUser = false;
  bool _isLoading = true;

  bool get isProUser => _isProUser;
  bool get isLoading => _isLoading;

  SubscriptionProvider() {
    _init();
  }

  Future<void> _init() async {
    // 1. 서비스 초기화
    await SubscriptionService.init();

    // 2. 초기 상태 확인
    _isProUser = await SubscriptionService.checkProStatus();
    _isLoading = false;
    notifyListeners();

    // 3. 실시간 업데이트 리스너 등록 (앱 사용 중 결제/만료 시 자동 반영)
    SubscriptionService.listenToPurchaseUpdates((isPro) {
      if (_isProUser != isPro) {
        _isProUser = isPro;
        notifyListeners();
      }
    });
  }

  // 수동으로 Paywall 띄우기 (설정 화면 등에서 사용)
  Future<void> showPaywall() async {
    bool success = await SubscriptionService.showPaywall();
    if (success) {
      // 리스너가 처리하겠지만, 즉각적인 반응을 위해 한번 더 체크
      _isProUser = true;
      notifyListeners();
    }
  }

  // 구매 복원
  Future<void> restore() async {
    _isLoading = true;
    notifyListeners();
    _isProUser = await SubscriptionService.restorePurchases();
    _isLoading = false;
    notifyListeners();
  }
}