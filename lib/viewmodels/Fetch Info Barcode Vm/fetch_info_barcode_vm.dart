import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:qpi_management/services/firestoreservices.dart';

class FetchInfoBarcodeVm extends ChangeNotifier {
  final Firestoreservices _service = Firestoreservices();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  FirebaseAuth get auth => _auth;
  Firestoreservices get service => _service;

  List<Map<String, dynamic>> fetchedInfo = [];

  get keyPrefix_ => null;

  Map<String, String> _toStringMap(dynamic raw, {required String keyPrefix}) {
    if (raw is Map) {
      return raw.map((k, v) => MapEntry(k.toString(), v?.toString() ?? ''));
    }
    if (raw is List) {
      return {
        for (int i = 0; i < raw.length; i++)
          '$keyPrefix_${i + 1}': raw[i].toString(),
      };
    }
    return <String, String>{};
  }

  Future<void> fetchInfobarcode() async {
    final currentUserId = _auth.currentUser?.uid;
    if (currentUserId == null) {
      log('no Logged in User found');
      return;
    }
    final companyId = await service.getFieldFun(
      "user",
      currentUserId,
      'company_id',
    );
    log('company id is $companyId');
    //we will succesfully fetch the collection from firestor
    final snapshot = await FirebaseFirestore.instance
        .collection('saved_items')
        .orderBy('createdAt', descending: true)
        .where('company_id', isEqualTo: companyId)
        .get();
    log(snapshot.docs.toString());
    //now we will
    final data = snapshot.docs.map((doc) {
      final docData = doc.data();
      final normalizedSpecs = _toStringMap(
        docData['specifications'],
        keyPrefix: 'spec',
      );
      final normalizedInfo = _toStringMap(docData['info'], keyPrefix: 'info');

      log(
        'barcode=${docData['barcode']} specs=${normalizedSpecs.length} info=${normalizedInfo.length}',
      );

      return {
        'id': doc.id,
        ...docData,
        'specifications': normalizedSpecs,
        'info': normalizedInfo,
      };
    }).toList();

    log('fetched data: $data');
    fetchedInfo = data;

    notifyListeners();
  }
}
