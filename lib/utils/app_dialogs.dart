import 'package:flutter/material.dart';
import 'package:sustained_engaged_teams/providers/auth_provider.dart';
import 'package:sustained_engaged_teams/utils/app_colors.dart';
import 'package:sustained_engaged_teams/utils/app_strings.dart';
import 'package:provider/provider.dart';


class AppDialogs{

  Future showCustomDialog(BuildContext context,heading,message,onTapFunction){
    return   showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            backgroundColor: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                      height:50,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color:AppColors.appBlackColor,
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child:Center(
                      child:Text(
                   heading,textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color:AppColors.appWhiteColor),
                  ),
                      ),
                  ),
                   
                  Icon(Icons.check_circle, color: AppColors.appBtnColor, size: 120),
                
                 
                 
                  Padding(padding: EdgeInsets.only(right:10,left:10),
                  child: Text(message,textAlign: TextAlign.center,),
                  ),
                
                 Padding(padding: EdgeInsets.only(right:10,left:10),
                  child:SizedBox(
                    
                    width: double.infinity,
                  child:ElevatedButton(
            
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.appBlueColor,
                    ),
                      
                    onPressed:()=>onTapFunction(context),
                
                    child: Text(
                      AppStrings.continueBtnText,
                      style: TextStyle(color: AppColors.appWhiteColor),
                    ),
                  ),
                  ),
                 ),
                ],
              ),
            ),
          );
        });
  }
  
}