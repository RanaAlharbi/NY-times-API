import 'package:flutter/material.dart';
import 'package:proj_w_rana/features/splash/screen/splash_screen.dart';
import 'package:proj_w_rana/services/set_up.dart';
import 'package:proj_w_rana/theme/app_theme.dart';

void main() {
  setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.theme,
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
