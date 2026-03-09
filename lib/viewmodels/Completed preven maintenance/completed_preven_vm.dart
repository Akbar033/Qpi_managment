import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:qpi_management/models/preventive_maintenance/preventive_Model.dart';
import 'package:qpi_management/repository/Maintenance_stausRepo/maintenance_repo.dart';
import 'package:qpi_management/services/firestoreservices.dart';

class CompletedPrevenVM extends ChangeNotifier {
  CompletedPrevenVM({
    MaintenanceRepository? repository,
    Firestoreservices? firestoreServices,
    FirebaseAuth? auth,
  }) : _repository = repository ?? MaintenanceRepository(),
       _firestoreservices = firestoreServices ?? Firestoreservices(),
       _auth = auth ?? FirebaseAuth.instance;

  final MaintenanceRepository _repository;
  final Firestoreservices _firestoreservices;
  final FirebaseAuth _auth;

  final List<PreventiveModel> _completedItems = [];
  bool _isLoading = false;
  String? _errorMessage;

  //getting the all completed preventive maintenance which we create upper private variable

  List<PreventiveModel> get completedItems => _completedItems;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  //function for setting the Loading state
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  //function for fetching the completed preventive maintenance
  Future<void> fetchCompletedItems() async {
    _setLoading(true);
    _errorMessage = null;

    try {
      final userId = _auth.currentUser?.uid;
      if (userId == null) {
        _completedItems.clear();
        _errorMessage = 'No logged-in user found';
        return;
      }

      final companyId = await _firestoreservices.getFieldFun(
        'user',
        userId,
        'company_id',
      );

      final items = await _repository.getMaintenanceByStatus(
        'completed',
        companyId,
      );
      _completedItems
        ..clear()
        ..addAll(items);
    } catch (e) {
      log(e.toString());
    } finally {
      _setLoading(false);
    }
  }
}
