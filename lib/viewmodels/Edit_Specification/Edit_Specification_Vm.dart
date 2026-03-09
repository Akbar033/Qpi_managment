import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:qpi_management/services/firestoreservices.dart';

class EditSpecificaationVm extends ChangeNotifier {
  List<String> items = [];
  Map<String, List<String>> specificationsMap = {};
  String? selectedItem;

  //fetch company id

  Future<String?> getCompanyId() async {
    final currentId = FirebaseAuth.instance.currentUser?.uid;
    if (currentId == null) {
      log('not user found');
      return null;
    }
    final companyId = await Firestoreservices().getFieldFun(
      'user',
      currentId,
      'company_id',
    );
    return companyId;
  }

  //fetch item
  Future<void> fetchItems() async {
    final companyId = await getCompanyId();
    final snapshot = await FirebaseFirestore.instance
        .collection('items')
        .where('id', isEqualTo: companyId)
        .get();

    items.clear();
    specificationsMap.clear();

    for (var doc in snapshot.docs) {
      final data = doc.data();
      final item = data['item'];
      final specs = List<String>.from(data['specifications']);

      items.add(item);
      specificationsMap[item] = specs;
    }
    notifyListeners();
  }

  Future<void> updateSpecification({
    required String itemName,
    required int index,
    required String newValue,
  }) async {
    final companyId = await getCompanyId();
    final snapshot = await FirebaseFirestore.instance
        .collection('items')
        .where('item', isEqualTo: itemName)
        .where('id', isEqualTo: companyId)
        .get();

    // final doc = snapshot.docs.first;
    for (var doc in snapshot.docs) {
      final docLast = snapshot.docs.last;
      log('✔✔firs doc${doc.data().toString()}');
      log("last doc ${docLast.data().toString()}");
      List<String> specs = List<String>.from(doc['specifications']);

      specs[index] = newValue;

      await doc.reference.update({'specifications': specs});

      // update local state
      specificationsMap[itemName] = specs;
      notifyListeners();
    }
  }

  void selectItem(String item) {
    selectedItem = item;
    notifyListeners();
  }
}
