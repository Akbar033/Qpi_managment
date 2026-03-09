import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:qpi_management/views/Admin%20panel/adminPanel.dart';
import 'package:qpi_management/views/Create_info_barcode/create_info_barcode.dart';
//import 'package:qpi_management/models/userModel.dart';

class LoginVm extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  bool _isPasswordVisible = false;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  FirebaseAuth get auth => _auth;
  bool get isPasswordVisible => _isPasswordVisible;

  Future<void> logout() async {
    log('below user is login');
    log(auth.currentUser?.email ?? '💢logout no user');
    auth.signOut();
    log(auth.currentUser?.uid ?? ' no user');
  }

  //function for login user
  Future<User?> login(String email, String pass, BuildContext ctx) async {
    User? user;
    _setLoading(true);
    _errorMessage = null;

    try {
      UserCredential credential = await auth.signInWithEmailAndPassword(
        email: email,
        password: pass,
      );
      if (!ctx.mounted) return null;

      String uid = auth.currentUser!.uid;
      user = credential.user!;
      log(auth.currentUser?.email ?? 'no email');
      String userRole = await fetchRole(uid);
      if (!ctx.mounted) return user;

      if (userRole == 'Admin') {
        log((user.toString()));
        Navigator.pushReplacement(
          ctx,
          MaterialPageRoute(builder: (_) => const AdminPanel()),
        );
      } else {
        Navigator.pushAndRemoveUntil(
          ctx,
          MaterialPageRoute(builder: (_) => const CreateInfoBarcode()),
          (route) => false,
        );
        log(userRole);
        ScaffoldMessenger.of(ctx).showSnackBar(
          SnackBar(
            content: Center(
              child: Text(
                'your role is tech',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ),
        );
        log('navigator to home');
      }
      log(user.email!);
      log(uid);
    } on FirebaseAuthException catch (e) {
      log('error occured $e');
      _errorMessage = e.message ?? 'Login failed. Please try again.';
      if (ctx.mounted) {
        ScaffoldMessenger.of(ctx).showSnackBar(
          SnackBar(content: Text(_errorMessage!)),
        );
      }
    } catch (e) {
      log('other error occured $e');
      _errorMessage = 'Unexpected error. Please try again.';
      if (ctx.mounted) {
        ScaffoldMessenger.of(ctx).showSnackBar(
          SnackBar(content: Text(_errorMessage!)),
        );
      }
    } finally {
      _setLoading(false);
    }
    return user;
  }

  // function fo fetch role
  Future<String> fetchRole(String id) async {
    DocumentSnapshot snapshot = await FirebaseFirestore.instance
        .collection('user')
        .doc(id)
        .get();

    Map<String, dynamic> data = snapshot.data() as Map<String, dynamic>;
    final role = data['role'];
    log('✔roles   $role');
    if (role != null) {
      log(role);
    } else {
      log('no admin here ');
    }
    return role;
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }
}
