import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:qpi_management/core/baseModel.dart';

class Firestoreservices<T extends Basemodel> {
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  //service funtion for to map
  Future<void> onSave({
    required String collection,
    required String doc,
    required T model,
  }) async {
    await firestore.collection(collection).doc(doc).set(model.toMap());
  }

  //service function for if you want to save data without change to avoid override
  Future<String> generateId({
    required String collection,
    required String doc,
  }) async {
    final ref = firestore.collection(collection).doc(doc);

    return firestore.runTransaction<String>((transaction) async {
      final snapshot = await transaction.get(ref);

      int lastId = 0;

      if (snapshot.exists) {
        lastId = snapshot.data()?['lastId'] ?? 0;
      } else {
        transaction.set(ref, {'lastId': 0});
      }

      final newId = lastId + 1;

      transaction.update(ref, {'lastId': newId});

      // returns like: 01, 02, 03
      return newId.toString().padLeft(2, '0').toString();
    });
  }

  // services function for getting the field
  Future<String> getFieldFun(
    String collection,
    String doc,
    String field,
  ) async {
    final snapShot = await FirebaseFirestore.instance
        .collection(collection)
        .doc(doc)
        .get();
    final data = snapShot.data();

    final firestoreField = data![field];

    return firestoreField;
  }
}
