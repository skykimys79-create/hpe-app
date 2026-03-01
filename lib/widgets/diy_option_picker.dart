// lib/widgets/diy_option_picker.dart
import 'package:flutter/material.dart';

class DIYOptionPicker extends StatefulWidget {
  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;
  final String label;

  const DIYOptionPicker({
    super.key,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    required this.label,
  });

  @override
  State<DIYOptionPicker> createState() => _DIYOptionPickerState();
}

class _DIYOptionPickerState extends State<DIYOptionPicker> {
  void _increment() {
    if (widget.value < widget.max) {
      widget.onChanged(widget.value + 1);
    }
  }

  void _decrement() {
    if (widget.value > widget.min) {
      widget.onChanged(widget.value - 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.label,
          style: const TextStyle(
            color: Colors.black87, // [수정] 라벨 검은색
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          width: 60,
          decoration: BoxDecoration(
            color: Colors.white, // [수정] 배경 흰색
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade400), // [수정] 테두리 연한 회색
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.2),
                spreadRadius: 1,
                blurRadius: 3,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.keyboard_arrow_up, color: Colors.black), // [수정] 화살표 검은색
                onPressed: _increment,
              ),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 4),
                width: double.infinity,
                color: Colors.grey[100], // [수정] 숫자 배경 아주 연한 회색 (구분감)
                alignment: Alignment.center,
                child: Text(
                  widget.value.toString().padLeft(2, '0'),
                  style: const TextStyle(
                    color: Colors.black, // [수정] 숫자 검은색
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black), // [수정] 화살표 검은색
                onPressed: _decrement,
              ),
            ],
          ),
        ),
      ],
    );
  }
}