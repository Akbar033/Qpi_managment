import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:qpi_management/Constants/Preventive_string.dart';
import 'package:qpi_management/core/Services/get_companyId_service.dart';
import 'package:qpi_management/enums/miantenance/maintenance_enum.dart';
import 'package:qpi_management/models/preventive_maintenance/preventive_Model.dart';
import 'package:qpi_management/repository/timePickerRepo.dart';
import 'package:qpi_management/services/firestoreservices.dart';

class PreventiVm extends ChangeNotifier {
  final Map<String, TextEditingController> controllers = {};
  final service = Firestoreservices<PreventiveModel>();
  GetCompanyidService idServices = GetCompanyidService();
  final DaterPickerRepo datePickerRepo = DaterPickerRepo();
  DateTime? selectedMaintenanceDate;
  bool isSubmitting = false;

  //int id = 0x1;

  // constructor to initialize controllers for each field
  PreventiVm() {
    for (var field in PreventiveString.fields) {
      controllers[field] = TextEditingController();
      log(" here is field:- $field here is lenght:-${field.length}");
    } // this is output of controllers map {device: TextEditingController, model: TextEditingController, ... and son on for each field}
  }
  @override
  void dispose() {
    for (var controller in controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  //gettin company id for preventive
  String companyId = '';
  Future<void> fetchLoginCompanyId() async {
    try {
      final loginCompanyId = await service.getFieldFun(
        'user',
        FirebaseAuth.instance.currentUser!.uid,
        'company_id',
      );

      if (loginCompanyId.isNotEmpty) {
        log('Company ID: $loginCompanyId');
      } else {
        log('Company ID is null or empty');
      }
      companyId = loginCompanyId;
      log("thsi is $companyId");
    } catch (e, stackTrace) {
      log('Error while fetching company id: $e');
      log('StackTrace: $stackTrace');
    }
  }

  //buildModel because this model consist instance membet
  PreventiveModel buildPreventiveModel(String genId) {
    return PreventiveModel(
      companyid: companyId,
      deccription: controllers[PreventiveString.description]?.text ?? 'null',
      device: controllers[PreventiveString.deviceName]!.text,
      id: genId,
      location: controllers[PreventiveString.locaiton]?.text ?? 'null',
      maintenanceDate: selectedMaintenanceDate ?? DateTime.now(),
      model: controllers[PreventiveString.model]?.text ?? 'null',

      malfunctionType:
          controllers[PreventiveString.malfuntionType]?.text ?? 'null',
      msintenanceStatue: selectedStatus,
      doesmachineStop: selectedYesNo,
    );
  }

  //function to save preventive maintenance data to firestore
  Future<void> saveToFirestore() async {
    final genId = await service.generateId(
      collection: 'counter',
      doc: 'preventive',
    );
    // final genId = await generateId();
    final model = buildPreventiveModel(genId);
    try {
      controllers.forEach((key, value) {
        log('$key => ${value.text}');
      });

      await service.onSave(
        collection: 'preventive_maintenance',
        doc: "0X$genId",
        model: model,
      );
      notifyListeners();
    } on FirebaseException catch (e) {
      log('firebase exception: $e');
    } catch (e) {
      log('error saving preventive maintenance: $e');
    }
  }

  void clearForm() {
    for (final controller in controllers.values) {
      controller.clear();
    }
    selectedMaintenanceDate = null;
    selectedStatus = MaintenanceStatus.pending;
    selectedYesNo = MachineStop.yes;
    notifyListeners();
  }

  Future<bool> submitPreventiveRequest() async {
    if (isSubmitting) return false;
    isSubmitting = true;
    notifyListeners();

    try {
      await fetchLoginCompanyId();
      await saveToFirestore();
      clearForm();
      return true;
    } catch (e) {
      log('error submitting preventive maintenance: $e');
      return false;
    } finally {
      isSubmitting = false;
      notifyListeners();
    }
  }

  //select the status of maintenance in radio button
  MaintenanceStatus selectedStatus = MaintenanceStatus.pending;
  void selectStatus(status) {
    selectedStatus = status;
    log('selected statu :${selectedStatus.name}');
    notifyListeners();
  }

  MachineStop selectedYesNo = MachineStop.yes;
  //code for selecting machine stop
  void machineStatus(selecOne) {
    selectedYesNo = selecOne;
    log('does machine stop ${selectedYesNo.name}');
    notifyListeners();
  }

  Future<void> pickMaintenanceDate(BuildContext context) async {
    await datePickerRepo.selectDate(context);
    final picked = datePickerRepo.selectedDate;
    if (picked == null) return;
    selectedMaintenanceDate = picked;
    final month = picked.month.toString().padLeft(2, '0');
    final day = picked.day.toString().padLeft(2, '0');
    controllers[PreventiveString.maintenanceDate]?.text =
        '${picked.year}-$month-$day';
    notifyListeners();
  }
}
