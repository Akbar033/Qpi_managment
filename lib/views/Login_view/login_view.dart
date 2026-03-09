import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/viewmodels/Login_Vm/Login_Vm.dart';
import 'package:qpi_management/views/Login_view/widgets/login_background.dart';
import 'package:qpi_management/views/Login_view/widgets/login_form_card.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin(LoginVm vm) async {
    await vm.login(
      _emailController.text.trim(),
      _passController.text.trim(),
      context,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LoginBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Consumer<LoginVm>(
                builder: (context, vm, _) {
                  return LoginFormCard(
                    emailController: _emailController,
                    passwordController: _passController,
                    isLoading: vm.isLoading,
                    isPasswordVisible: vm.isPasswordVisible,
                    onTogglePasswordVisibility: vm.togglePasswordVisibility,
                    onLoginPressed: () => _handleLogin(vm),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
