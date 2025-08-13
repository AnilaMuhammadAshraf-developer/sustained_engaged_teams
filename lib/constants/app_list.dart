import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:sustained_engaged_teams/utils/app_colors.dart';
import 'package:sustained_engaged_teams/utils/app_strings.dart';


final List<Map<String, dynamic>> roleList = [
  {"role": AppStrings.roleUser, "title": AppStrings.signInAsUser},

  {"role": AppStrings.roleDryCleaner, "title": AppStrings.signInAsDryCleaner},
  {"role": AppStrings.roleRider, "title": AppStrings.signInAsRider},
];


final List<Map<String, dynamic>> socialButtonList = [
  {
    "label": AppStrings.signInWithEmail,
    "type": AppStrings.typeEmail,
    "icon": Icons.email,
    "bgColor": AppColors.appBlueColor,
    "textColor": AppColors.appWhiteColor,
    "iconColor": AppColors.appWhiteColor,
  },
  {
    "label": AppStrings.signInWithPhone,
    "icon": Icons.phone,
    "type": AppStrings.typePhone,
    "bgColor": AppColors.appGreenColor,
    "textColor": AppColors.appWhiteColor,
    "iconColor": AppColors.appWhiteColor,
  },

  {
    "label": AppStrings.signInWithGoogle,
    "icon": FontAwesomeIcons.google,
    "type": AppStrings.typeGoogle,
    "bgColor": AppColors.appRedColor,
    "textColor": AppColors.appWhiteColor,
    "iconColor": AppColors.appWhiteColor,
  },

  {
    "label": AppStrings.signInWithApple,
    "icon": Icons.apple,
    "type": AppStrings.typeApple,
    "bgColor": AppColors.appBlackColor,
    "textColor": AppColors.appWhiteColor,
    "iconColor": AppColors.appWhiteColor,
  },
];
