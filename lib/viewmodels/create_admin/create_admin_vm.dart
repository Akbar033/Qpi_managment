import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';
import 'package:qpi_management/Constants/user_constant.dart';
import 'package:qpi_management/models/user_model/user_model.dart';
import 'package:qpi_management/repository/user_repo.dart';
import 'package:qpi_management/services/firestoreservices.dart';

class CreateAdminVm extends ChangeNotifier {
  final Firestoreservices fieldService = Firestoreservices();
  final Map<String, TextEditingController> controllers = {};
  final UserRepo userRepo = UserRepo();
  String selectedRole = 'Admin';
  final Firestoreservices services = Firestoreservices();
  bool loading = false;

  String adminCompanyId = '';
  bool isCreatinAdmin = true;

  CreateAdminVm() {
    for (var field in UserString.userFields) {
      controllers[field] = TextEditingController();
    }
  }

  @override
  void notifyListeners() {
    print("🔁 notifyListeners called");
    super.notifyListeners();
  }

  //now no neep we will check it later
  Future<String> fetchCompanyId() async {
    FirebaseAuth auth = FirebaseAuth.instance;
    final currentUserId = auth.currentUser!.uid;
    final uid = currentUserId;
    final id = await services.getFieldFun('user', uid, 'comapany_id');
    return id;
  }

  Usermodel buildUser() {
    return Usermodel(
      name: controllers[UserString.firstName]!.text,
      lastName: controllers[UserString.lastName]!.text,
      email: controllers[UserString.email]!.text,
      pass: controllers[UserString.password]!.text,
      companyId: controllers[UserString.companyId]!.text,
      role: selectedRole,
    );
  }

  Future<void> createAdmin(BuildContext ctx) async {
    loading = true;
    notifyListeners();
    await userRepo.signUp(buildUser(), ctx);
    loading = false;
    notifyListeners();
  }

  void selectRoleFun(String? selectRole) {
    if (selectRole == null) return;
    selectedRole = selectRole;
    notifyListeners();
  }

  void disposeControllers() {
    for (var c in controllers.values) {
      c.dispose();
      super.dispose();
    }
  }

  bool showPass = false;
  void showPassFun() {
    showPass = !showPass;
    notifyListeners();
  }
}
