import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_c16_sat/core/theme/app_colors.dart';
import 'package:islami_c16_sat/modules/sura.dart';

class SuraDetails extends StatefulWidget {
  static const String route = 'SuraDetails';
  SuraDetails({super.key});

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  Sura? sura;
  String? suraDetails;
  List<String> ayat = [];
  @override
  Widget build(BuildContext context) {
    sura ??= ModalRoute.of(context)!.settings.arguments as Sura;
    if (suraDetails == null) {
      readSuraDetails(sura?.id ?? "");
    }
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: AppColors.gold),
        ),
        title: Text(
          sura?.suraEn ?? "",
          style: TextStyle(
            color: AppColors.gold,
            fontSize: 20,
            fontFamily: 'jana',
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            opacity: 0.2,
            image: AssetImage("assets/images/sura_details_bg.png"),
            fit: BoxFit.fill,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: SafeArea(
            child: Column(
              children: [
                Row(
                  textDirection: TextDirection.ltr,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset('assets/images/left_corner.png'),
                    Text(
                      sura?.suraAr ?? "",
                      style: TextStyle(
                        color: AppColors.gold,
                        fontSize: 24,
                        fontFamily: 'jana',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Image.asset('assets/images/right_corner.png'),
                  ],
                ),
                SizedBox(height: 42),
                // Expanded(
                //   child: ListView.builder(
                //     itemCount: ayat.length,
                //     itemBuilder: (context, index) {
                //       return Container(
                //         margin: EdgeInsets.all(4),
                //         padding: EdgeInsets.all(16),
                //         decoration: BoxDecoration(
                //             borderRadius: BorderRadius.circular(16),
                //             border: Border.all(color: AppColors.gold)),
                //         child: Center(
                //           child: Text(
                //             "[ ${index + 1} ]" + ayat[index],
                //             style: TextStyle(
                //               color: AppColors.gold,
                //               fontSize: 18,
                //             ),
                //             textAlign: TextAlign.center,
                //           ),
                //         ),
                //       );
                //     },
                //   ),
                // ),

                Expanded(
                  child: SingleChildScrollView(
                      child: Text.rich(
                    TextSpan(
                        children: ayat.map(
                      (e) {
                        int index = ayat.indexOf(e);
                        return TextSpan(
                            text: e,
                            style:
                                TextStyle(color: AppColors.white, fontSize: 18),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                showModalBottomSheet(
                                  context: context,
                                  builder: (context) {
                                    return Container(
                                      color: AppColors.white,
                                      child: Center(
                                        child: Text(e),
                                      ),
                                    );
                                  },
                                );
                              },
                            children: [
                              TextSpan(
                                  text: " ( ${index + 1} ) ",
                                  style: TextStyle(
                                      fontFamily: "aya",
                                      color: AppColors.gold,
                                      fontSize: 24)),
                            ]);
                      },
                    ).toList()),
                    textDirection: TextDirection.rtl,
                  )),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void readSuraDetails(String id) async {
    suraDetails = await rootBundle.loadString('assets/suras/$id.txt');
    ayat = suraDetails!.trim().split('\n');
    print(ayat);
    setState(() {});
  }
}
