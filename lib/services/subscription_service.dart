// lib/services/subscription_service.dart

import 'dart:io';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:purchases_ui_flutter/purchases_ui_flutter.dart';

class SubscriptionService {
  // 실제 구글 플레이 콘솔 및 RevenueCat 대시보드와 일치하는 키여야 합니다.
  static const _apiKey = 'goog_jbGfTbeWKcRIGlXBfVSwzuunwPE';

  // Entitlement ID (RevenueCat 대시보드 설정값)
  static const _entitlementId = 'premium';

  /// 데스크톱 환경 여부 (Windows/macOS/Linux)
  static bool get _isDesktop => Platform.isWindows || Platform.isMacOS || Platform.isLinux;

  // 초기화 함수
  static Future<void> init() async {
    // 데스크톱: RevenueCat 미지원 → 초기화 건너뜀
    if (_isDesktop) return;

    // 디버그 로그 활성화
    await Purchases.setLogLevel(LogLevel.debug);

    PurchasesConfiguration configuration;
    if (Platform.isAndroid) {
      configuration = PurchasesConfiguration(_apiKey);
      await Purchases.configure(configuration);
    }
    // iOS 설정이 필요하다면 else if (Platform.isIOS) 추가
  }

  // 현재 프리미엄 상태 확인
  static Future<bool> checkProStatus() async {
    if (_isDesktop) return true; // 데스크톱: 항상 Pro
    try {
      CustomerInfo customerInfo = await Purchases.getCustomerInfo();
      return customerInfo.entitlements.all[_entitlementId]?.isActive ?? false;
    } on PlatformException catch (e) {
      print("구독 상태 확인 실패: $e");
      return false;
    }
  }

  // 결제 화면(Paywall) 표시
  static Future<bool> showPaywall() async {
    if (_isDesktop) return true; // 데스크톱: Paywall 불필요
    try {
      // RevenueCat UI로 Paywall 표시
      PaywallResult result = await RevenueCatUI.presentPaywallIfNeeded(_entitlementId);
      return result == PaywallResult.purchased || result == PaywallResult.restored;
    } catch (e) {
      print("Paywall 오류: $e");
      return false;
    }
  }

  // 구매 복원
  static Future<bool> restorePurchases() async {
    if (_isDesktop) return true; // 데스크톱: 복원 불필요
    try {
      CustomerInfo customerInfo = await Purchases.restorePurchases();
      return customerInfo.entitlements.all[_entitlementId]?.isActive ?? false;
    } catch (e) {
      print("구매 복원 실패: $e");
      return false;
    }
  }

  // 실시간 상태 업데이트 리스너 등록 (Provider에서 사용)
  static void listenToPurchaseUpdates(Function(bool isPro) onUpdate) {
    if (_isDesktop) return; // 데스크톱: 리스너 불필요
    Purchases.addCustomerInfoUpdateListener((customerInfo) {
      bool isPro = customerInfo.entitlements.all[_entitlementId]?.isActive ?? false;
      onUpdate(isPro);
    });
  }
}