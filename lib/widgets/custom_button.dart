import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:sustained_engaged_teams/utils/app_colors.dart';
import 'package:sustained_engaged_teams/utils/app_font_style.dart';

class CustomButton extends StatelessWidget {
  final String label;
  final Function(BuildContext) onSubmit;
  final double? width;
  final double? height;
  final Color? gradientColor1;
  final Color? gradientColor2;
  const CustomButton({
    super.key,
    required this.label,
    required this.onSubmit,
    required this.width,
    required this.height,
    this.gradientColor1,
    this.gradientColor2,
  });
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onSubmit(context),
      child: Container(
        width: width,
        height: height,
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(3),
          color: gradientColor1 == null ? AppColors.appBlueColor : null,
          gradient:
              gradientColor1 != null
                  ? LinearGradient(
                    colors: [gradientColor1!, gradientColor2!],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                  : null,
        ),
        child: Center(child: Text(label, style: AppFontStyle.boldWhiteText)),
      ),
    );
  }
}
