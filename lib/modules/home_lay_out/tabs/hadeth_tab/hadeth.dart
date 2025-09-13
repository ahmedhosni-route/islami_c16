import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_c16_sat/core/theme/app_colors.dart';
import 'package:islami_c16_sat/modules/hadeth_details/hadeth_details.dart';
import 'package:islami_c16_sat/modules/home_lay_out/models/hadeth_data.dart';

class HadethTab extends StatefulWidget {
  const HadethTab({super.key});

  @override
  State<HadethTab> createState() => _HadethTabState();
}

class _HadethTabState extends State<HadethTab> {
  List<HadethData> ahadeth = [];
  @override
  void initState() {
    super.initState();
    readHadeth();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/hadeth.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Image.asset(
              'assets/images/appbar_logo.png',
              width: 299,
              height: 141,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: CarouselSlider.builder(
                  itemCount: ahadeth.length,
                  itemBuilder: (context, index, realIndex) {
                    return InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, HadethDetails.route,arguments: ahadeth[index]);
                      },
                      child: Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: AppColors.gold,
                            image: DecorationImage(
                                opacity: 0.2,
                                image: AssetImage("assets/images/HadithCardBackGround.png"))
                          ),
                          child: Column(
                            children: [
                              Row(
                                textDirection: TextDirection.ltr,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Image.asset('assets/images/left_corner.png',color: AppColors.primary,),
                                  Expanded(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        ahadeth[index].title,
                                        style: TextStyle(
                                          color: AppColors.primary,
                                          // fontSize: 20,
                                          fontFamily: 'jana',
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Image.asset('assets/images/right_corner.png',color: AppColors.primary,),
                                ],
                              ),

                              Text(ahadeth[index].body,style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold
                              ),
                              textDirection: TextDirection.rtl,
                              )],
                          )),
                    );
                  },
                  options: CarouselOptions(
                      height: double.infinity,
                      enlargeCenterPage: true,
                      enlargeFactor: 0.2),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> readHadeth() async {
    for (int i = 0; i < 50; i++) {
      String hadeth =
          await rootBundle.loadString("assets/hadeeth/h${i + 1}.txt");
      ahadeth.add(HadethData(
          title: hadeth.split("\n")[0], body: hadeth.split("\n")[1]));
    }
    setState(() {});
  }
}
