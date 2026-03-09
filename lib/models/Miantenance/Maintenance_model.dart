import 'package:qpi_management/core/baseModel.dart';
import 'package:qpi_management/enums/miantenance/maintenance_enum.dart';

abstract class MaintenanceModel extends Basemodel<MaintenanceModel> {
  String device;
  String model;
  String? maintenanceName;
  String id;
  String location;
  String deccription;
  DateTime maintenanceDate;
  MaintenanceStatus msintenanceStatue;
  String? companyid;

  MaintenanceModel({
    required this.device,
    required this.model,
    this.maintenanceName,
    required this.id,
    required this.location,
    required this.maintenanceDate,
    this.msintenanceStatue = MaintenanceStatus.pending,
    required this.deccription,
    this.companyid,
  });
  // each child must provide prefix now
  String get prefix;

  // Shared mapping
  Map<String, dynamic> maintenanceMap() {
    return {
      'device': device,
      'model': model,
      'id': '$prefix$id', // magic here
      'location': location,
      'maintenanceDate': maintenanceDate,
      'maintenanceStatus': msintenanceStatue.name,
      'description': deccription,
      'comapany_id': companyid,
    };
  }
}// this class is main  class for maintenance and it will have all the common properties and methods for both preventive and correctivie