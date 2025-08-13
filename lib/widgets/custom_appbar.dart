import 'package:flutter/material.dart';
import 'package:sustained_engaged_teams/utils/app_assets_path.dart';
import 'package:sustained_engaged_teams/utils/app_font_style.dart';
import 'package:sustained_engaged_teams/utils/app_navigation.dart';
import 'package:sustained_engaged_teams/utils/app_route_name.dart';


class CustomAppbar extends StatelessWidget implements PreferredSizeWidget{
  final String? title;
  final bool isDrawerScreen;
  final bool isProfileScreen;
  const CustomAppbar({super.key,  this.title,this.isDrawerScreen=false,this.isProfileScreen=false});
 

 void _onEditIconPressed(BuildContext context){
   AppNavigation.pushTo(context,AppRouteName.EDIT_PROFILE_SCREEN_ROUTE);
 }


  @override
  Widget build(BuildContext context){
    return AppBar(
        backgroundColor: Colors.transparent, 
        elevation: 0,
        centerTitle: true,
        title:title!=null ? Text(title!,style: AppFontStyle.boldText) : null,
        leading: isDrawerScreen ?
      
        Padding(padding:EdgeInsets.only(left:7,top:10),
        child: GestureDetector(
          onTap:(){
            print("drawer open hona chaiye yahan ");
               Scaffold.of(context).openDrawer(); 
          },
          child:Image.asset(AppAssetsPath.appHomeLeadingIcon)
        ),
        
        )

        : Padding(padding:EdgeInsets.only(),
        child: GestureDetector(
          onTap:()=>AppNavigation.goBack(context),
          child:Image.asset(AppAssetsPath.appLeadingIcon)
        ),
        
        ),
        actions: [
          isProfileScreen ?
          Padding(padding: EdgeInsets.only(),
          child:IconButton(onPressed:()=>_onEditIconPressed(context), icon:Image.asset(AppAssetsPath.profileEditIcon))
          ): SizedBox.shrink()
        ],
        );
  }
  
@override
Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}