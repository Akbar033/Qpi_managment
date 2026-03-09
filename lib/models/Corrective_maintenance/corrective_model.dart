import 'package:qpi_management/models/Miantenance/Maintenance_model.dart';

class CorrectiveModel extends MaintenanceModel {
  String maintenanceType;

  CorrectiveModel({
    this.maintenanceType = 'Corrective maintenance',
    required super.msintenanceStatue,
    required super.deccription,
    required super.device,
    required super.model,
    required super.id,
    required super.location,
    required super.maintenanceDate,
  });

  @override
  Map<String, dynamic> toMap() {
    return {...maintenanceMap(), 'maintenanceType': maintenanceType};
  }

  @override
  String get prefix => 'CR';
}
