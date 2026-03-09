import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:qpi_management/enums/miantenance/maintenance_enum.dart';
import 'package:qpi_management/models/Miantenance/Maintenance_model.dart';

class PreventiveModel extends MaintenanceModel {
  String isPreventive;
  String malfunctionType;

  // enum of machine stop
  MachineStop doesmachineStop;

  PreventiveModel({
    this.isPreventive = 'Preventive Maintenance',
    this.doesmachineStop = MachineStop.yes,
    required this.malfunctionType,
    required super.device,
    required super.model,
    required super.id,
    required super.location,
    required super.maintenanceDate,
    required super.msintenanceStatue,
    required super.deccription,
    super.companyid,
  });

  //toMap from generic
  @override
  Map<String, dynamic> toMap() {
    return {
      ...maintenanceMap(),
      'ispreventive': isPreventive,
      'doseMachineStrop': doesmachineStop.name,
      'maufuctionType': malfunctionType,
    };
  }

  factory PreventiveModel.fromMap(
    Map<String, dynamic> genFromMap,
    String docId,
  ) {
    final machineStopRaw = genFromMap['doseMachineStrop'];
    final machineStop = MachineStop.values.firstWhere(
      (value) => value.name == machineStopRaw,
      orElse: () => MachineStop.yes,
    );

    final statusRaw = genFromMap['maintenanceStatus'];
    final maintenanceStatus = MaintenanceStatus.values.firstWhere(
      (value) => value.name == statusRaw,
      orElse: () => MaintenanceStatus.pending,
    );

    final maintenanceDateRaw = genFromMap['maintenanceDate'];
    final maintenanceDate = maintenanceDateRaw is Timestamp
        ? maintenanceDateRaw.toDate()
        : maintenanceDateRaw is DateTime
        ? maintenanceDateRaw
        : DateTime.now();

    return PreventiveModel(
      isPreventive: (genFromMap['ispreventive'] ?? 'Preventive Maintenance')
          .toString(),
      doesmachineStop: machineStop,
      malfunctionType:
          (genFromMap['malfunctionType'] ?? genFromMap['maufuctionType'] ?? '')
              .toString(),
      device: (genFromMap['device'] ?? '').toString(),
      model: (genFromMap['model'] ?? '').toString(),
      //the id will be generated from the document id if the id field is not present in the map or is empty
      id: docId,
      location: (genFromMap['location'] ?? '').toString(),
      maintenanceDate: maintenanceDate,
      msintenanceStatue: maintenanceStatus,
      deccription: (genFromMap['description'] ?? '').toString(),
      companyid: (genFromMap['comapany_id'] ?? '').toString(),
    );
  }

  @override
  String get prefix => 'PR';
}
