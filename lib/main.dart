import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sustained_engaged_teams/providers/auth_provider.dart';
import 'package:sustained_engaged_teams/utils/app_colors.dart';
import 'package:sustained_engaged_teams/utils/app_route_name.dart';
import 'package:sustained_engaged_teams/utils/app_router.dart';
import 'package:sustained_engaged_teams/utils/app_strings.dart';
import 'package:provider/provider.dart';



Future<void> main() async {
  runApp(
   MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
       
      ],
      child: const MyApp(),
    ),
  );
 
}
 
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812), 
      minTextAdapt: true,       
      splitScreenMode: true,  
      builder: (context, child) {
       return  MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appTitle,
      theme:ThemeData(
        scaffoldBackgroundColor: AppColors.appWhiteColor
      ),
      initialRoute: AppRouteName.LOGIN_SCREEN_ROUTE,
      onGenerateRoute: AppRouter.onGenerateRoute, 
     
      
     
      
    );

      },
       child: SizedBox(),
      
    );
    
  }
}




