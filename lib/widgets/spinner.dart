import 'dart:async';
import 'package:flutter/material.dart';

class Spinner extends StatefulWidget {
  const Spinner({super.key});

  @override
  State<Spinner> createState() => _SpinnerState();
}

class _SpinnerState extends State<Spinner> {
  final List<Color> _colors = [const Color(0xFF00D4FF), Color(0xFFB517FF), Color(0xFFFF2DAA)];
  int _index = 0;
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(milliseconds: 900), (_) {
      if (mounted) setState(() => _index = (_index + 1) % _colors.length);
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CircularProgressIndicator(
      valueColor: AlwaysStoppedAnimation<Color>(_colors[_index]),
      strokeWidth: 5,
    );
  }
}
