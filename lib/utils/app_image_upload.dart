import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sustained_engaged_teams/providers/auth_provider.dart';
import 'package:provider/provider.dart';


class AppImageUpload{


    Future<void> pickImage(BuildContext context) async {
        final authProvider = Provider.of<AuthProvider>(
      context,
      listen: false,
    );
    final picker = ImagePicker();

    // Ask source using bottom sheet
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: Icon(Icons.photo_library),
                title: Text('Gallery'),
                onTap: () async {
                  Navigator.pop(context);
                  final pickedFile = await picker.pickImage(
                    source: ImageSource.gallery,
                  );
                  if (pickedFile != null) {
                    authProvider.updateImageFile(File(pickedFile.path));
                  }
                },
              ),
              ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text('Camera'),
                onTap: () async {
                  Navigator.pop(context);
                  final pickedFile = await picker.pickImage(
                    source: ImageSource.camera,
                  );
                  if (pickedFile != null) {
                     authProvider.updateImageFile(File(pickedFile.path));
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
 
  
}