import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:qpi_management/core/Services/user_session_service.dart';
import 'package:qpi_management/views/Admin%20panel/adminPanel.dart';
import 'package:qpi_management/views/Create_info_barcode/create_info_barcode.dart';
import 'package:qpi_management/views/Login_view/login_view.dart';

class UserSessionVm extends ChangeNotifier {
  final AuthServices _authServices = AuthServices();

  Future<void> checkSession(BuildContext context) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      log("No active session. Navigate to login");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginView()),
      );
      return;
    }

    final role = await _authServices.getUserRole();
    log("Role: $role");

    if (role == "Admin") {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const AdminPanel()),
        (route) => false,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const CreateInfoBarcode()),
      );
    }
  }
}
