package com.axiscompany.hpe

import android.os.Bundle // [추가] onCreate 오버라이딩을 위해 필요
import androidx.activity.enableEdgeToEdge // [추가] Edge-to-Edge 활성화 함수
import io.flutter.embedding.android.FlutterFragmentActivity

class MainActivity: FlutterFragmentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        // [추가] 앱 실행 시 전체 화면(Edge-to-Edge) 모드를 활성화하여
        // Android 15의 강제 적용에 대비하고, 이전 버전에서도 동일한 경험을 제공합니다.
        enableEdgeToEdge()

        super.onCreate(savedInstanceState)
    }
}
