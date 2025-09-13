import 'package:flutter/material.dart';
import 'package:islami_c16_sat/core/theme/app_colors.dart';
import 'package:islami_c16_sat/modules/home_lay_out/home_lay_out.dart';

class SplashScreen extends StatefulWidget {
  static const  String route = 'Splash';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds:3 ) , (){
      Navigator.pushReplacementNamed(context, HomeLayOut.route);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(child: Image.asset('assets/images/splash_logo.png')),
              Image.asset('assets/images/route.png' , width: 244, height: 108,)
            ],
          ),
        ),
      ),

    );
  }
}
