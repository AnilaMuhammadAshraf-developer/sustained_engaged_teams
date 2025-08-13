import 'package:flutter/material.dart';
import 'package:sustained_engaged_teams/constants/app_data.dart';
import 'package:sustained_engaged_teams/utils/app_colors.dart';


class CustomBottombar extends StatelessWidget{

  final int selectedIndex;
  final Function(int) onClick;
  const CustomBottombar({super.key,required this.selectedIndex,required this.onClick});
  @override
  Widget build(BuildContext context){
   var pages=AppData().bottomNavPagesList;
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.appWhiteColor,
      selectedItemColor: AppColors.appTextFieldColor,
      unselectedItemColor: AppColors.appBottomNavTextColor,

      currentIndex: selectedIndex,
      onTap:onClick,
      items:List.generate(pages.length,(index){
        return BottomNavigationBarItem(icon: pages[index]['icon'],label:pages[index]['label']);
      })
    );
  }
}