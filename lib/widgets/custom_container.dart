import 'package:flutter/material.dart';
import 'package:sustained_engaged_teams/utils/app_assets_path.dart';
import 'package:sustained_engaged_teams/utils/app_font_style.dart';


class CustomContainer extends StatelessWidget{
  final String title;

  const CustomContainer({super.key,required this.title});
  @override
  Widget build(BuildContext context){
    return Container(
      child:Column(
        children: [
              Padding(
          padding:EdgeInsets.only(top:1),
          
            child:Image.asset(AppAssetsPath.appLogo,width: 290,)
          
        ),
        SizedBox(height:10),
        Text(title,style:AppFontStyle.boldSizedText),
        SizedBox(height:10),
        ],
      ),
     
     
    );
  }
}