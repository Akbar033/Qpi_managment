import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:qpi_management/models/preventive_maintenance/preventive_Model.dart';

class MaintenanceRepository {
  FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<List<PreventiveModel>> getMaintenanceByStatus(
    String status,
    String loginUserComapnayId,
  ) async {
    // here we will use the will show the latest preventive maintenance on the top of the list so we will use orderBy method created at field for that we will order in
    try {
      final snapshot = await firestore
          .collection('preventive_maintenance')
          .orderBy('maintenanceDate', descending: true)
          .where('maintenanceStatus', isEqualTo: status)
          .where('comapany_id', isEqualTo: loginUserComapnayId)
          .get();

      return snapshot.docs
          .map((doc) => PreventiveModel.fromMap(doc.data(), doc.id))
          .toList();
    } on FirebaseException catch (e) {
      throw Exception(e);
    }
  }
}
