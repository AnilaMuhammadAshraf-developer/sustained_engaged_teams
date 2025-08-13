import 'dart:io';

import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier{
  String _userRole='';
  String _loginType='';
  bool _isLoading=false;
  String get userRole=>_userRole;
  String get loginType=>_loginType;
  File? _imageFile;
  bool get isLoading=>_isLoading;
  
  File? get imageFile=>_imageFile;
  void onUserRoleSelection(userRole){
     _userRole=userRole;
    notifyListeners();
  }

   void onloginTypeSelection(loginType){
     _loginType=loginType;
    notifyListeners();
  }

  void isLoadingUpdate(value){
    _isLoading=value;
    notifyListeners();
  }

  void updateImageFile(File? pickImage){
    _imageFile=pickImage;
       notifyListeners();
  }
}