import 'package:flutter/material.dart';
import 'package:islami_c16_sat/modules/hadeth_details/hadeth_details.dart';
import 'package:islami_c16_sat/modules/home_lay_out/home_lay_out.dart';
import 'package:islami_c16_sat/modules/splash_screen/splash_screen.dart';
import 'package:islami_c16_sat/modules/sura_details/sura_details.dart';

void main() {
  runApp(Islami());
}

class Islami extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // new dev
    return MaterialApp(
      theme: ThemeData(
        fontFamily: 'jana',
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: SplashScreen.route,
      routes: {
        SplashScreen.route: (context) => SplashScreen(),
        HomeLayOut.route: (context) => HomeLayOut(),
        SuraDetails.route: (_) => SuraDetails(),
        HadethDetails.route: (_) => HadethDetails()
      },
    );
  }
}
