import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:qpi_management/models/preventive_maintenance/preventive_Model.dart';
import 'package:qpi_management/repository/Maintenance_stausRepo/maintenance_repo.dart';
import 'package:qpi_management/services/firestoreservices.dart';

class PendingPreventiveVm extends ChangeNotifier {
  PendingPreventiveVm({
    MaintenanceRepository? repository,
    Firestoreservices? firestoreService,
    FirebaseAuth? auth,
  }) : _repository = repository ?? MaintenanceRepository(),
       _firestoreService = firestoreService ?? Firestoreservices(),
       _auth = auth ?? FirebaseAuth.instance;

  final MaintenanceRepository _repository;
  final Firestoreservices _firestoreService;
  final FirebaseAuth _auth;

  final List<PreventiveModel> _pendingItems = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<PreventiveModel> get pendingItems => _pendingItems;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchPendingItems() async {
    _setLoading(true);
    _errorMessage = null;

    try {
      final userId = _auth.currentUser?.uid;
      if (userId == null) {
        _pendingItems.clear();
        _errorMessage = 'No logged-in user found.';
        return;
      }

      final companyId = await _firestoreService.getFieldFun(
        'user',
        userId,
        'company_id',
      );

      final items = await _repository.getMaintenanceByStatus(
        'pending',
        companyId,
      );

      _pendingItems
        ..clear()
        ..addAll(items);
    } catch (_) {
      _pendingItems.clear();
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
  Future<void> deletePendingItem(String docId) async {
    try {
      await FirebaseFirestore.instance
          .collection('preventive_maintenance')
          .doc(docId)
          .delete();

      log('item with id $docId deleted successfully');
      _pendingItems.removeWhere((item) => item.id == docId);
      notifyListeners();
    } catch (e) {
      e.toString();
    }
  }
}
