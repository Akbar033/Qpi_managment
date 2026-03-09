import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreResubaleRepo {
  FirebaseFirestore firestore = FirebaseFirestore.instance;

  // ignore: non_constant_identifier_names
  Future<void> fetchDocument(String collection, String? doc) async {
    try {
      await firestore.collection(collection).doc(doc).get();
    } on FirebaseException catch (e) {
      log('error occured${e.toString()}');
    } catch (e) {
      log(e.toString());
    }
  }
}
