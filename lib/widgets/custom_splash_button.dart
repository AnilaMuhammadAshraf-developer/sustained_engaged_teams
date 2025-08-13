
import 'package:flutter/material.dart';
import 'package:sustained_engaged_teams/utils/app_assets_path.dart';
import 'package:sustained_engaged_teams/utils/app_colors.dart';
import 'package:sustained_engaged_teams/utils/app_font_style.dart';


class CustomSplashButton extends StatelessWidget{
  final String label;
  final Function(BuildContext) onSubmit;
  final double? width;
  final double? height;
  const CustomSplashButton({super.key,required this.label,required this.onSubmit,required this.width,required this.height});
  @override
  Widget build(BuildContext context){
    return InkWell(
      onTap:()=>onSubmit(context),
      child:Container(
        width: width,
        height:height,
   
      decoration:BoxDecoration(
      borderRadius: BorderRadius.circular(30),
        color:AppColors.appBtnColor
      ),
      
      child:Row
      (
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: AppColors.appSplashCircleColor,
            child: Image.asset(AppAssetsPath.appSplashRightIcon),
          ),
          
          SizedBox(width:30),
          Text(label,style:AppFontStyle.boldWhiteText,)


      ],
      ),
      ),
    );
  }
}