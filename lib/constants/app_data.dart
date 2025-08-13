

import 'package:flutter/material.dart';
import 'package:sustained_engaged_teams/screens/auth/profile/profile.dart';
import 'package:sustained_engaged_teams/screens/core/home.dart';
import 'package:sustained_engaged_teams/screens/core/master.dart';
import 'package:sustained_engaged_teams/utils/app_assets_path.dart';
import 'package:sustained_engaged_teams/utils/app_colors.dart';

class AppData {
  final List<Map<String, dynamic>> bottomNavPagesList = [
    {'title': 'Nearby Dry Cleaner', 'screen': HomeScreen(), 'icon': Image.asset(AppAssetsPath.appDrawerHomeIcon),'label':'Home'},
    {'title': 'My Bookings', 'screen': HomeScreen(), 'icon': Image.asset(AppAssetsPath.appDrawerBookingIcon),'label':'My Bookings'},
    
    {
      'label':'Notifications',
      'title': 'Notifications',
      'screen': HomeScreen(),
      'icon': Icon(Icons.notifications),
    },
    {'label':'My Profile','title': 'My Profile', 'screen': ProfileScreen(), 'icon': Icon(Icons.person)},
  ];

  final List<Map<String, dynamic>> drawerList = [
    {'title': 'Home', 'screen': MasterScreen(), 'icon': Image.asset(AppAssetsPath.appDrawerHomeIcon)},
    {'title': 'Booking History', 'screen': MasterScreen(), 'icon': Image.asset(AppAssetsPath.appDrawerBookingIcon)},
    {
      'title': 'Settings',
      'screen': MasterScreen(),
      'icon':Image.asset(AppAssetsPath.appDrawerSettingIcon),
    },
    {
      'title': 'Privacy Policy',
      'screen': MasterScreen(),
      'icon':Image.asset(AppAssetsPath.appDrawerPPIcon),
    },
    {'title': 'Terms & Conditions', 'screen': MasterScreen(), 'icon': Image.asset(AppAssetsPath.appDrawerTCIcon)},
    
  ];
}
