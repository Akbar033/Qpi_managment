import 'package:firebase_auth/firebase_auth.dart';
import 'package:qpi_management/services/firestoreservices.dart';

class GetCompanyidService {
  final servces = Firestoreservices();
  FirebaseAuth auth = FirebaseAuth.instance;

  Future<void> getCompanyId() async {
    await servces.getFieldFun('user', auth.currentUser!.uid, "company_id");
  }
}
