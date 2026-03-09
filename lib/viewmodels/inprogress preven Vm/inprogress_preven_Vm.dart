import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:qpi_management/models/preventive_maintenance/preventive_Model.dart';
import 'package:qpi_management/repository/Maintenance_stausRepo/maintenance_repo.dart';
import 'package:qpi_management/services/firestoreservices.dart';

class InProgressPreventiveVm extends ChangeNotifier {
  InProgressPreventiveVm({
    MaintenanceRepository? repository,
    Firestoreservices? firestoreService,
    FirebaseAuth? auth,
  }) : _repository = repository ?? MaintenanceRepository(),
       _firestoreService = firestoreService ?? Firestoreservices(),
       _auth = auth ?? FirebaseAuth.instance;

  final MaintenanceRepository _repository;
  final Firestoreservices _firestoreService;
  final FirebaseAuth _auth;

  final List<PreventiveModel> _inProgresItems = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<PreventiveModel> get inProgresItems => _inProgresItems;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchinProgresItems() async {
    _setLoading(true);
    _errorMessage = null;

    try {
      final userId = _auth.currentUser?.uid;
      if (userId == null) {
        _inProgresItems.clear();
        _errorMessage = 'No logged-in user found.';
        return;
      }

      final companyId = await _firestoreService.getFieldFun(
        'user',
        userId,
        'company_id',
      );

      final items = await _repository.getMaintenanceByStatus(
        'inProgress',
        companyId,
      );

      _inProgresItems
        ..clear()
        ..addAll(items);
    } catch (_) {
      _inProgresItems.clear();
      _errorMessage = 'Unable to load pending preventive items.';
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  //deleting the pending preventive maintenance by id dires
  Future<void> deleteinProgresItem(String docId) async {
    try {
      await FirebaseFirestore.instance
          .collection('preventive_maintenance')
          .doc(docId)
          .delete();

      log('item with id $docId deleted successfully');
      _inProgresItems.removeWhere((item) => item.id == docId);
      notifyListeners();
    } catch (e) {
      e.toString();
    }
  }
}
