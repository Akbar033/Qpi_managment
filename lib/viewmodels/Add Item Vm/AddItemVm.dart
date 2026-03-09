import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:qpi_management/services/firestoreservices.dart';

class AdditemVM extends ChangeNotifier {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  FirebaseFirestore get firebseFirestore => _firebaseFirestore;
  final TextEditingController itemController = TextEditingController();
  final List<TextEditingController> specificationController = [
    TextEditingController(),
  ];

  //Add more Specification
  void addMoreSpecification() {
    specificationController.add(TextEditingController());

    notifyListeners();
  }

  String adminId = '';

  Future<String?> getComapnyId() async {
    log('starting id :- $adminId');
    final curentUserId = FirebaseAuth.instance.currentUser?.uid;
    if (curentUserId == null) {
      log('this is $curentUserId');
      return null;
    }
    final id = await Firestoreservices().getFieldFun(
      'user',
      curentUserId,
      'company_id',
    );
    adminId = id;
    log('this is user id:- $adminId');
    return adminId;
    log('last return $adminId');
  }

  // Save data to Firestore
  Future<void> saveItem(BuildContext context) async {
    try {
      // 🔴 1. Validate item name
      if (itemController.text.trim().isEmpty) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('enter item')));
        log('Validation failed: Item name is empty');
        return;
      }

      // 🔴 2. Validate specifications (remove empty ones)
      final specs = specificationController
          .map((c) => c.text.trim())
          .where((text) => text.isNotEmpty)
          .toList();

      if (specs.isEmpty) {
        log('Validation failed: No specifications added');
        return;
      }

      // 🔴 3. Save to Firestore
      await _firebaseFirestore.collection('items').add({
        'item': itemController.text.trim(),
        'specifications': specs,
        'id': adminId,
      });

      // 🔴 4. Clear controllers after success
      itemController.clear();
      specificationController.clear();
      specificationController.add(
        TextEditingController(),
      ); // keep one empty field

      notifyListeners();
    } catch (e) {
      log('Error saving item: $e');
    }
  }

  // dispose the controller to release memory
  @override
  void dispose() {
    itemController.dispose();
    for (var c in specificationController) {
      c.dispose();
    }
    super.dispose();
  }
}
