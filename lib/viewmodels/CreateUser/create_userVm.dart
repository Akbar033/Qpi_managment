import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:qpi_management/Constants/UserFormModel.dart';
import 'package:qpi_management/models/user_model/user_model.dart';
import 'package:qpi_management/repository/user_repo.dart';
import 'package:qpi_management/services/firestoreservices.dart';

class CreateUservm extends ChangeNotifier {
  final form = Userformmodel();
  String companyId = '';
  FirebaseAuth auth = FirebaseAuth.instance;

  //getting the same comapny id which was already use for admin
  Future<String?> getComapanyId() async {
    final uid = auth.currentUser?.uid;
    if (uid == null) {
      return null; // user not logged in
    }

    final id = await Firestoreservices().getFieldFun(
      'user',
      uid,
      'company_id', // check spelling
    );

    companyId = id ?? ''; // assign empty if null
    return companyId;
  }

  Usermodel usermodel() {
    return Usermodel(
      name: form.firestName.text,
      lastName: form.lastName.text,
      email: form.email.text,
      pass: form.pass.text,
      role: form.role.text,
      companyId: companyId,
    );
  }

  //registed function for user
  Future<void> createUser(BuildContext ctx) async {
    final data = await UserRepo().signUp(usermodel(), ctx);

    await UserRepo().signUp(usermodel(), ctx);
  }

  // clear controller
  void clearform() {
    form.clearController();
  }

  //dispose controller
  @override
  void dispose() {
    super.dispose();
    form.disposeController();
  }
}
