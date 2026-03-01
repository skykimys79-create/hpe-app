// test/widget_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hpe/main.dart'; // HpeApp을 가져오기 위해 main.dart를 import 합니다.

void main() {
  testWidgets('MainScreen UI smoke test', (WidgetTester tester) async {
    // 1. 테스트할 앱의 최상위 위젯(HpeApp)을 빌드합니다.
    // 이렇게 하면 MainScreen이 MaterialApp 등 필요한 모든 부모 위젯을 가지게 됩니다.
    // [Modified] hasSeenInstruction: true로 설정하여 안내 화면을 건너뛰고 실행합니다.
    await tester.pumpWidget(const HpeApp(hasSeenInstruction: true, isDesktop: false));

    // [Added] 스플래시 화면 등 초기 네비게이션이 완료되고 메인 화면이 뜰 때까지 기다립니다.
    await tester.pumpAndSettle();

    // 2. AppBar의 제목이 올바르게 표시되는지 확인합니다.
    expect(find.text('HPE'), findsOneWidget);

    // 3. 8개의 그리드 아이템이 포함된 GridView가 화면에 있는지 확인합니다.
    expect(find.byType(GridView), findsOneWidget);

    // 4. 그리드 아이템 중 '자세분석' 텍스트가 있는지 확인하여 그리드가 잘 로드되었는지 검증합니다.
    expect(find.text('자세분석'), findsOneWidget);

    // 5. 하단 네비게이션 바에 '홈' 아이콘이 있는지 확인합니다.
    expect(find.widgetWithIcon(BottomNavigationBar, Icons.home_filled), findsOneWidget);
  });
}