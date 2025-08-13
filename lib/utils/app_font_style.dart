import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sustained_engaged_teams/utils/app_colors.dart';

class AppFontStyle {
  static const boldText = TextStyle(fontWeight: FontWeight.bold);
  static const underLineText = TextStyle(decoration: TextDecoration.underline);
  static const underLineBoldText = TextStyle(
    decoration: TextDecoration.underline,
    fontWeight: FontWeight.bold,
  );
  static const mainColorText=TextStyle(color:AppColors.appBlueColor,fontWeight: FontWeight.bold);
  static const mainColorSizedText=TextStyle(color:AppColors.appBlueColor,fontWeight: FontWeight.bold,fontSize: 24);
   static const blackColorText=TextStyle(color:AppColors.appBlackColor,fontWeight: FontWeight.bold);
  static const boldWhiteText = TextStyle(fontWeight: FontWeight.bold,color: AppColors.appWhiteColor);
  static final boldSizedText = TextStyle(fontWeight: FontWeight.bold,fontSize: 20.sp);
  static const mainColorWithUnderlineText=TextStyle(color:AppColors.appTextFieldColor,fontWeight: FontWeight.bold,decoration: TextDecoration.underline);
  static const generalSansText=TextStyle(fontFamily:'GeneralSans',fontSize: 16,fontWeight: FontWeight.w400);

}
