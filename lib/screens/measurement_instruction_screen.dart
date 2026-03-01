// lib/screens/measurement_instruction_screen.dart
import 'package:flutter/material.dart';
import 'package:hpe/l10n/app_localizations.dart';

class MeasurementInstructionScreen extends StatelessWidget {
  const MeasurementInstructionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          l10n.measurementManual,
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 1.0,
        leading: IconButton(
          icon: Padding(
            padding: const EdgeInsets.all(5.0),
            child: Image.asset('assets/images/logo.png', fit: BoxFit.contain),
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Scrollbar(
          thumbVisibility: true,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(24.0),
              // [중요] ARB 파일에서 정의한 내용을 호출합니다.
              child: Text(
                l10n.measurementManualContent,
                style: const TextStyle(
                  fontSize: 15.0,
                  height: 1.6, // 줄 간격을 넉넉하게 주어 가독성 향상
                  color: Colors.black87,
                  fontFamily: 'NanumGothic', // 폰트가 있다면 적용
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}