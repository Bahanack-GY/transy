import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_layout.dart';

void main() {
  runApp(const TransyApp());
}

class TransyApp extends StatelessWidget {
  const TransyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Transy',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomeLayout(),
    );
  }
}
