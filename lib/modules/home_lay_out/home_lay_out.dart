import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami_c16_sat/core/theme/app_colors.dart';
import 'package:islami_c16_sat/modules/home_lay_out/tabs/hadeth_tab/hadeth.dart';
import 'package:islami_c16_sat/modules/home_lay_out/tabs/quran_tab/quran_tab.dart';
import 'package:islami_c16_sat/modules/home_lay_out/tabs/radio/radio.dart';
import 'package:islami_c16_sat/modules/home_lay_out/tabs/sebha/sebha.dart';
import 'package:islami_c16_sat/modules/home_lay_out/tabs/time/time.dart';

class HomeLayOut extends StatefulWidget {
  static const String route = 'home';
  const HomeLayOut({super.key});

  @override
  State<HomeLayOut> createState() => _HomeLayOutState();
}

class _HomeLayOutState extends State<HomeLayOut> {
  int index = 0;
  List<Widget> tabs = [
    QuranTab(),
    HadethTab(),
    Sebha(),
    RadioTab(),
    Time(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.primary,
      body: tabs[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (index) {
          this.index = index;
          setState(() {});
        },
        backgroundColor: AppColors.gold,
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: false,
        selectedItemColor: AppColors.white,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/icons/svg/ic_quran.svg'),
            label: 'Quran',
            activeIcon: Container(
              padding: EdgeInsets.symmetric(vertical: 6, horizontal: 20),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(.5),
                borderRadius: BorderRadius.circular(66),
              ),
              child: SvgPicture.asset(
                'assets/icons/svg/ic_quran.svg',
                colorFilter: const ColorFilter.mode(
                  AppColors.white,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/icons/svg/ic_hadeth.svg'),
            label: 'Hadeth',
            activeIcon: Container(
              padding: EdgeInsets.symmetric(vertical: 6, horizontal: 20),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(.5),
                borderRadius: BorderRadius.circular(66),
              ),
              child: SvgPicture.asset(
                'assets/icons/svg/ic_hadeth.svg',
                colorFilter: const ColorFilter.mode(
                  AppColors.white,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/icons/svg/ic_sebha.svg'),
            label: 'Sebha',
            activeIcon: Container(
              padding: EdgeInsets.symmetric(vertical: 6, horizontal: 20),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(.5),
                borderRadius: BorderRadius.circular(66),
              ),
              child: SvgPicture.asset(
                'assets/icons/svg/ic_sebha.svg',
                colorFilter: const ColorFilter.mode(
                  AppColors.white,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/icons/svg/ic_radio.svg'),
            label: 'Radio',
            activeIcon: Container(
              padding: EdgeInsets.symmetric(vertical: 6, horizontal: 20),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(.5),
                borderRadius: BorderRadius.circular(66),
              ),
              child: SvgPicture.asset(
                'assets/icons/svg/ic_radio.svg',
                colorFilter: const ColorFilter.mode(
                  AppColors.white,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset('assets/icons/svg/ic_time.svg'),
            label: 'Time',
            activeIcon: Container(
              padding: EdgeInsets.symmetric(vertical: 6, horizontal: 20),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(.5),
                borderRadius: BorderRadius.circular(66),
              ),
              child: SvgPicture.asset(
                'assets/icons/svg/ic_time.svg',
                colorFilter: const ColorFilter.mode(
                  AppColors.white,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
