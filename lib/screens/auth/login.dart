import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sustained_engaged_teams/providers/auth_provider.dart';
import 'package:sustained_engaged_teams/utils/app_assets_path.dart';
import 'package:sustained_engaged_teams/utils/app_colors.dart';
import 'package:sustained_engaged_teams/utils/app_font_style.dart';
import 'package:sustained_engaged_teams/utils/app_strings.dart';
import 'package:sustained_engaged_teams/utils/app_validations.dart';
import 'package:sustained_engaged_teams/utils/functions/auth/login_functions.dart';
import 'package:sustained_engaged_teams/widgets/custom_button.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    return Scaffold(
      
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.all(12.w),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
               Padding(
          padding:EdgeInsets.only(top:1.h,),
          
            child: Center(child:Image.asset(AppAssetsPath.appLogo,width: 290.w,))
          
        ),
        SizedBox(height:50.h),
              
              Text(AppStrings.signIn,style: AppFontStyle.mainColorSizedText,), 
               SizedBox(height: 10.h),
              Text(AppStrings.pleaseSigninToContinue,style: AppFontStyle.generalSansText,),

              SizedBox(height: 10.h),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                  
                     TextFormField(
                      
                          controller: _emailController,
                          validator:
                              (value) => AppValidations().isEmptyField(
                                value,
                                AppStrings.emailField,
                              ),
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 10.h,
                              horizontal: 16.w,
                            ),
                            filled: true,
                            hintText: AppStrings.emailHintText,
                           fillColor: AppColors.appLightGreyColor,
                            prefixIcon: Icon(
                              Icons.email,
                              color: AppColors.appRedColor,
                            ),

                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color:AppColors.appLightGreyColor,
                              )
                             
                            ),
                            focusedBorder: OutlineInputBorder(
                                
                              borderSide: BorderSide(
                                color: AppColors.appTextFieldBorderColor,
                                width: 2.w,
                              ),
                            ),
                          ),
                        ),
                      
                    SizedBox(height: 10.h),
                
          
                    CustomButton(
                      width: 350.w,
                      height: 50.h,
                      label: AppStrings.continueBtnText,
                      onSubmit:
                          (context) =>onLoginEmailSubmit(
                                    context,
                                    _formKey,
                                    _emailController.text,
                                  )
                                  
                    ),
                  ],
                ),
              ),
          
            ],
          ),
        ),
      ),
    );
  }
}
