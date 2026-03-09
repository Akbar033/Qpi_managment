import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:qpi_management/enums/enum_state.dart';
import 'package:qpi_management/repository/create_barcode_repo.dart';
import 'package:qpi_management/services/firestoreservices.dart';

class InfomationBarVm extends ChangeNotifier {
  AppStatus status = AppStatus.intializin;
  String? errorMessage;
  String? successMessage;
  String? savedBarcodeForPreview;
  bool isLoading = false;

  final List<Map<String, dynamic>> itemList = [];
  final TextEditingController barcodeController = TextEditingController();
  final List<TextEditingController> specControllers = [];
  final List<TextEditingController> infoController = [TextEditingController()];

  String userCompanyId = '';
  String? selectedItemId;
  List<String> specificationsList = [];

  InfomationBarVm() {
    barcodeController.addListener(_onBarcodeChanged);
  }

  void _onBarcodeChanged() {
    errorMessage = null;
    successMessage = null;
    savedBarcodeForPreview = null;
    notifyListeners();
  }

  Future<void> loadItemsForUser() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId == null) {
        errorMessage = 'User is not logged in.';
        return;
      }
      userCompanyId = await Firestoreservices().getFieldFun(
        'user',
        userId,
        'company_id',
      );
      QuerySnapshot<Map<String, dynamic>> snapshot = await FirebaseFirestore
          .instance
          .collection('items')
          .where('id', isEqualTo: userCompanyId)
          .get();
      if (snapshot.docs.isEmpty) {
        snapshot = await FirebaseFirestore.instance
            .collection('items')
            .where('company_id', isEqualTo: userCompanyId)
            .get();
      }
      itemList
        ..clear()
        ..addAll(
          snapshot.docs.map(
            (doc) => {
              'id': doc.id,
              'item': doc.data()['item'] ?? '',
              'specifications': List<String>.from(
                doc.data()['specifications'] ?? const [],
              ),
            },
          ),
        );
      if (itemList.isEmpty) {
        errorMessage = 'No items found for your company.';
      }
    } catch (e) {
      log('loadItemsForUser error: $e');
      errorMessage = 'Failed to load items.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void selectItem(String? itemId) {
    selectedItemId = itemId;
    specificationsList = [];
    for (final c in specControllers) {
      c.dispose();
    }
    specControllers.clear();
    if (itemId == null) {
      notifyListeners();
      return;
    }
    final item = itemList.where((e) => e['id'] == itemId).toList();
    if (item.isEmpty) {
      notifyListeners();
      return;
    }
    specificationsList = List<String>.from(item.first['specifications']);
    specControllers.addAll(
      List.generate(specificationsList.length, (_) => TextEditingController()),
    );
    notifyListeners();
  }

  Future<void> saveDataToDatabase(String barcode) async {
    errorMessage = null;
    successMessage = null;
    status = AppStatus.loading;
    notifyListeners();
    try {
      final trimmedBarcode = barcode.trim();
      if (trimmedBarcode.isEmpty) {
        errorMessage = 'Please enter a barcode number';
        status = AppStatus.completed;
        notifyListeners();
        return;
      }
      if (selectedItemId == null) {
        errorMessage = 'Please select an item first';
        status = AppStatus.completed;
        notifyListeners();
        return;
      }
      final selected = itemList.firstWhere((e) => e['id'] == selectedItemId);
      final Map<String, String> specData = {};
      for (int i = 0; i < specificationsList.length; i++) {
        specData[specificationsList[i]] = specControllers[i].text.trim();
      }
      final infoMap = infoController.asMap().map(
        (i, c) => MapEntry('info_${i + 1}', c.text.trim()),
      );
      await FirebaseFirestore.instance.runTransaction((tx) async {
        final docRef = FirebaseFirestore.instance
            .collection('saved_items')
            .doc(trimmedBarcode);
        final snapshot = await tx.get(docRef);

        if (snapshot.exists) {
          return;
          throw Exception('Barcode already exists');
        }
        tx.set(docRef, {
          'company_id': userCompanyId,
          'barcode': trimmedBarcode,
          'item': selected['item'],
          'specifications': specData,
          'info': infoMap,
          'createdAt': FieldValue.serverTimestamp(),
        });
      });
      CreateBarcodeRepo().createBarcode(trimmedBarcode);
      status = AppStatus.completed;
      successMessage = 'Data saved successfully';
      savedBarcodeForPreview = trimmedBarcode;
      clearController();
      notifyListeners();
    } catch (e) {
      log('saveDataToDatabase error: $e');
      errorMessage = e.toString().replaceFirst('Exception: ', '');
      status = AppStatus.completed;
      notifyListeners();
    }
  }

  void addMoreInfo() {
    errorMessage = null;
    successMessage = null;
    infoController.add(TextEditingController());
    notifyListeners();
  }

  @override
  void dispose() {
    barcodeController.removeListener(_onBarcodeChanged);
    barcodeController.dispose();
    for (final c in specControllers) {
      c.dispose();
    }
    for (final c in infoController) {
      c.dispose();
    }
    super.dispose();
  }

  // clear controller
  void clearController() {
    for (final i in infoController) {
      i.clear();
    }
    for (final s in specControllers) {
      s.clear();
    }
  }
}
