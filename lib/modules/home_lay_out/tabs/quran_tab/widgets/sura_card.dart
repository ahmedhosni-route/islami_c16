import 'package:flutter/material.dart';
import 'package:islami_c16_sat/modules/sura.dart';

import '../../../../../core/theme/app_colors.dart';

class SuraCard extends StatelessWidget {
  final Sura sura;
  const SuraCard({super.key, required this.sura});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/aya.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: Text(
              sura.id,
              style: TextStyle(
                color: AppColors.white,
                fontSize: 20,
                fontFamily: 'jana',
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sura.suraEn,
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 20,
                    fontFamily: 'jana',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "${sura.verses} verses",
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 14,
                    fontFamily: 'jana',
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Text(
            sura.suraAr,
            style: TextStyle(
              color: AppColors.white,
              fontSize: 20,
              fontFamily: 'jana',
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
