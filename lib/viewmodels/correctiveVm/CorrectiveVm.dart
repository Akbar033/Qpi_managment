import 'package:flutter/material.dart';
import 'package:qpi_management/Constants/corretiveStrings.dart';
import 'package:qpi_management/enums/miantenance/maintenance_enum.dart';
import 'package:qpi_management/models/Corrective_maintenance/corrective_model.dart';
import 'package:qpi_management/services/firestoreservices.dart';

class Correctivevm extends ChangeNotifier {
  Map<String, TextEditingController> controllers = {};

  Correctivevm() {
    for (var field in CorretiveString.fields) {
      controllers[field] = TextEditingController();
    }
  }

  // for disposing controller
  @override
  void dispose() {
    for (var c in controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  CorrectiveModel buildCorrectiveModel(String genID) {
    return CorrectiveModel(
      deccription: controllers[CorretiveString.description]!.text,
      device: controllers[CorretiveString.deviceName]!.text ?? '',
      model: controllers[CorretiveString.model]!.text,
      id: genID,
      location: controllers[CorretiveString.location]!.text,
      maintenanceDate: DateTime.now(),
      msintenanceStatue: selectedStatus,
    );
  }

  Future<void> saveCorrMaintenance() async {
    final id = await Firestoreservices().generateId(
      collection: 'counter',
      doc: 'corrective',
    );

    Firestoreservices().onSave(
      collection: 'Correctiv_maintenance',
      doc: id,
      model: buildCorrectiveModel(id),
    );
  }

  //selecting the maintenance status
  MaintenanceStatus selectedStatus = MaintenanceStatus.pending;
  void changeStatus(status) {
    selectedStatus = status;
    notifyListeners();
  }
}
