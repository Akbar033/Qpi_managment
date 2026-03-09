import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:qpi_management/models/preventive_maintenance/preventive_Model.dart';
import 'package:qpi_management/repository/Maintenance_stausRepo/maintenance_repo.dart';

import 'package:qpi_management/services/firestoreservices.dart';

class FetchMaintenaceVm extends ChangeNotifier {
  MaintenanceRepository repository = MaintenanceRepository();
  final service = Firestoreservices();
  List<PreventiveModel> maintenanceList = [];
  FirebaseAuth auth = FirebaseAuth.instance;

  FetchMaintenaceVm() {
    Future.microtask(() => fetchByStatus());
  }

  Future<void> fetchByStatus() async {
    final loginComapnyId = await service.getFieldFun(
      'user',
      auth.currentUser!.uid,
      'company_id',
    );
    log(loginComapnyId);

    maintenanceList = await repository.getMaintenanceByStatus(
      'pending',
      loginComapnyId,
    );
    log(maintenanceList.toString());
    notifyListeners();
  }
}
