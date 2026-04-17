import 'package:flutter/material.dart';
import 'package:proj_w_rana/features/navigation/navigation_bar_screen.dart';
import 'package:proj_w_rana/features/splash/controller/splash_controller.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final SplashController controller = SplashController(durationSeconds: 3);

  @override
  void initState() {
    super.initState();
    controller.startSplash(context: context, nextScreen: NavigationBarScreen());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFCFE8DC),
      body: Center(
        child: Image.asset('assets/images/logo.png'),
      )
    );
  }
}
