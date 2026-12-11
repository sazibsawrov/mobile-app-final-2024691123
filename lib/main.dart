import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';

void main() => runApp(const DishQuestApp());

class DishQuestApp extends StatelessWidget {
  const DishQuestApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
      title: 'DishQuest',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen());
}
