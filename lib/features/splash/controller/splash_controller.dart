import 'dart:async';
import 'package:flutter/material.dart';

class SplashController {
  final int durationSeconds;
  SplashController({this.durationSeconds = 4});

  void startSplash({
    required BuildContext context,
    required Widget nextScreen,
  }) {
    Timer(Duration(seconds: durationSeconds), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => nextScreen),
      );
    });
  }
}