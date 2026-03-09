import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/viewmodels/create_admin/create_admin_vm.dart';
import 'package:qpi_management/views/Admin_SignUp/widgets/admin_signup_widgets.dart';

class AdminSignup extends StatefulWidget {
  const AdminSignup({super.key});

  @override
  State<AdminSignup> createState() => _AdminSignupState();
}

class _AdminSignupState extends State<AdminSignup> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Future<void> _onSubmit(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    await context.read<CreateAdminVm>().createAdmin(context);
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CreateAdminVm>();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF0F4FF), Color(0xFFF8FAFF), Color(0xFFFFFFFF)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const AdminSignupHeader(),
                    const SizedBox(height: 20),
                    AdminSignupFormCard(
                      formKey: _formKey,
                      vm: vm,
                      onSubmit: () => _onSubmit(context),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
