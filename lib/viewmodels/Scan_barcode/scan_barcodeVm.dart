import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qpi_management/services/firestoreservices.dart';

class ScanBarcodeVm extends ChangeNotifier {
  final MobileScannerController scannerController = MobileScannerController();
  bool isScanned = false;
  bool loading = false;
  String? errorMessage;
  String barcode = '';
  String? item;
  Map<String, String>? specifications;
  Map<String, String>? info;

  Future<String?> _getUserCompanyId() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;
    final companyId = await Firestoreservices().getFieldFun(
      'user',
      uid,
      'company_id',
    );
    return companyId.isEmpty ? null : companyId;
  }

  Future<Map<String, dynamic>?> _readSavedItem(
    String collectionName,
    String companyField,
    String companyId,
    String barcodeValue,
  ) async {
    final snap = await FirebaseFirestore.instance
        .collection(collectionName)
        .where(companyField, isEqualTo: companyId)
        .where('barcode', isEqualTo: barcodeValue)
        .limit(1)
        .get();
    if (snap.docs.isEmpty) return null;
    return snap.docs.first.data();
  }

  Future<void> fetchBarcodeInfo(String barcodeValue) async {
    errorMessage = null;
    item = null;
    specifications = null;
    info = null;
    final companyId = await _getUserCompanyId();
    if (companyId == null) {
      errorMessage = 'Unable to find logged in company id.';
      return;
    }
    Map<String, dynamic>? data = await _readSavedItem(
      'saved_items',
      'company_id',
      companyId,
      barcodeValue,
    );
    data ??= await _readSavedItem(
      'saved_item',
      'comapny_id',
      companyId,
      barcodeValue,
    );
    if (data == null) {
      errorMessage = 'No data found for this barcode in your company.';
      return;
    }
    item = data['item']?.toString();
    final rawSpecs = data['specifications'];
    final rawInfo = data['info'];
    if (rawSpecs is Map) {
      specifications = rawSpecs.map((k, v) => MapEntry(k.toString(), v.toString()));
    }
    if (rawInfo is Map) {
      info = rawInfo.map((k, v) => MapEntry(k.toString(), v.toString()));
    }
    log('Scan result item: $item');
  }

  Future<void> ondect(BarcodeCapture capture) async {
    if (isScanned || capture.barcodes.isEmpty) return;
    final raw = capture.barcodes.first.rawValue;
    if (raw == null || raw.trim().isEmpty) return;
    barcode = raw.trim();
    loading = true;
    isScanned = true;
    notifyListeners();
    await scannerController.stop();
    await fetchBarcodeInfo(barcode);
    loading = false;
    notifyListeners();
  }

  Future<void> rescan() async {
    barcode = '';
    item = null;
    specifications = null;
    info = null;
    errorMessage = null;
    loading = false;
    isScanned = false;
    notifyListeners();
    await scannerController.start();
  }
}
