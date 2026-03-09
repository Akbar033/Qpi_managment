import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:qpi_management/models/user_model/user_model.dart';

class UserRepo {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;

  Future<void> signUp(Usermodel userModel, BuildContext context) async {
    try {
      UserCredential credential = await auth.createUserWithEmailAndPassword(
        email: userModel.email,
        password: userModel.pass,
      );

      final id = credential.user!.uid;

      await firestore.collection('user').doc(id).set(userModel.toMap());
      log(credential.toString());
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}
