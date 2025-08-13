import 'package:flutter/material.dart';
import 'package:sustained_engaged_teams/utils/app_navigation.dart';
import 'package:sustained_engaged_teams/utils/app_route_name.dart';


void onLoginEmailSubmit(
  BuildContext context,
  GlobalKey<FormState> formKey,
  String email,
) async {
  print("email submit method");
  if (formKey.currentState!.validate()) {
    try {
      print("this is email: $email");

      Navigator.of(context).pop();
      AppNavigation.pushTo(context, AppRouteName.OTP_VERIFICATION_SCREEN_ROUTE);
    } catch (e) {
      print(e);
    }
  }
}
