import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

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
