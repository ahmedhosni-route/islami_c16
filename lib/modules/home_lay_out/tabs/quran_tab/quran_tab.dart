import 'package:flutter/material.dart';
import 'package:islami_c16_sat/core/app_conts.dart';
import 'package:islami_c16_sat/core/theme/app_colors.dart';
import 'package:islami_c16_sat/modules/home_lay_out/tabs/quran_tab/widgets/search_text_field.dart';
import 'package:islami_c16_sat/modules/home_lay_out/tabs/quran_tab/widgets/sura_card.dart';
import 'package:islami_c16_sat/modules/sura_details/sura_details.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../sura.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<Sura> quran = [];
  List<Sura> suraSearch = [];
  List<String> saved = [];

  @override
  void initState() {
    readQuran();
    getSaved();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/home_bg.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(
              'assets/images/appbar_logo.png',
              width: 299,
              height: 141,
            ),
            SizedBox(height: 21),
            SearchTextField(
              onChanged: (value) {
                search(value);
              },
            ),
            SizedBox(height: 20),
            if (saved.isNotEmpty && suraSearch.isEmpty)
              Text(
              'Most Recently ',
              style: TextStyle(
                color: AppColors.white,
                fontSize: 16,
                fontFamily: 'jana',
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 4),
            if (saved.isNotEmpty && suraSearch.isEmpty)
              SizedBox(
                height: 120,
                child: ListView.builder(
                  itemCount: saved.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    Sura sura = quran.firstWhere(
                      (element) {
                        return element.id == saved[index];
                      },
                    );
                    return InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, SuraDetails.route,
                            arguments: sura);
                      },
                      child: Container(
                        padding: EdgeInsets.all(8),
                        margin: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppColors.gold,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Text(sura.suraEn),
                                Text(sura.suraAr),
                                Text(sura.verses),
                              ],
                            ),
                            SizedBox(
                              width: 30,
                            ),
                            Image.asset("assets/images/rec_card.png")
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            SizedBox(height: 20),
            Text(
              'Sura List',
              style: TextStyle(
                color: AppColors.white,
                fontSize: 16,
                fontFamily: 'jana',
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            suraSearch.isNotEmpty
                ? Expanded(
                    child: ListView.separated(
                      itemBuilder: (context, index) => InkWell(
                          onTap: () {
                            saveSura(suraSearch[index].id);
                            Navigator.pushNamed(context, SuraDetails.route,
                                arguments: suraSearch[index]);
                          },
                          child: SuraCard(sura: suraSearch[index])),
                      separatorBuilder: (_, index) => Divider(
                          color: AppColors.white, indent: 20, endIndent: 20),
                      itemCount: suraSearch.length,
                    ),
                  )
                : Expanded(
                    child: ListView.separated(
                      itemBuilder: (context, index) => InkWell(
                          onTap: () {
                            saveSura(quran[index].id);
                            Navigator.pushNamed(context, SuraDetails.route,
                                arguments: quran[index]);
                          },
                          child: SuraCard(sura: quran[index])),
                      separatorBuilder: (_, index) => Divider(
                          color: AppColors.white, indent: 20, endIndent: 20),
                      itemCount: quran.length,
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  void readQuran() {
    for (int i = 0; i < arabicAuranSuras.length; i++) {
      quran.add(
        Sura(
          id: (i + 1).toString(),
          suraAr: arabicAuranSuras[i],
          suraEn: englishQuranSurahs[i],
          verses: AyaNumber[i],
        ),
      );
    }
    setState(() {});
  }

  Future<void> saveSura(String id) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    saved.insert(0, id);
    saved = saved.toSet().toList();
    await prefs.setStringList("saved", saved);
    setState(() {});
  }

  Future<void> getSaved() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    saved = prefs.getStringList("saved") ?? [];
    setState(() {});
  }

  void search(String q) {
    if (q.trim().isEmpty) {
      suraSearch.clear();
      setState(() {});
      return;
    }
    suraSearch.clear();
    suraSearch = quran.where(
      (element) {
        return element.suraAr.contains(q) || element.suraEn.contains(q);
      },
    ).toList();
    setState(() {});
  }
}
