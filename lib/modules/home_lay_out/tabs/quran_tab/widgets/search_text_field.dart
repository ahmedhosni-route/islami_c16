import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/theme/app_colors.dart';

class SearchTextField extends StatelessWidget {
  void Function(String)? onChanged;
   SearchTextField({super.key,required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      style: TextStyle(
        fontFamily: 'jana',
        color: AppColors.white,
      ),
      onChanged: onChanged,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.gold, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.gold, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.gold, width: 1),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.gold, width: 1),
        ),
        filled: true,
        fillColor: AppColors.primary.withOpacity(.4),
        prefixIcon: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SvgPicture.asset(
            'assets/icons/svg/ic_quran.svg',
            colorFilter: ColorFilter.mode(
              AppColors.gold,
              BlendMode.srcIn,
            ),
          ),
        ),
        hintText: 'Sura Name',
        hintStyle: TextStyle(
          fontFamily: 'jana',
          color: AppColors.white,
        ),
      ),
    );
  }
}
