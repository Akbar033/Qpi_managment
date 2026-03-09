import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:qpi_management/services/firestoreservices.dart';

class AuthServices {
  final FirebaseAuth auth = FirebaseAuth.instance;

  Future<String?> getUserRole() async {
    log("Checking session...");

    final user = auth.currentUser;

    if (user == null) {
      log("No user logged in");
      return null;
    }

    log("User ID: ${user.uid}");

    final role = await Firestoreservices().getFieldFun(
      'user',
      user.uid,
      'role',
    );

    log("Fetched role: $role");

    return role;
  }
}
