import 'package:flutter/material.dart';
import 'package:qpi_management/Constants/user_constant.dart';
import 'package:qpi_management/viewmodels/create_admin/create_admin_vm.dart';

class AdminSignupHeader extends StatelessWidget {
  const AdminSignupHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: const Color(0xFF1E3A8A),
          ),
          child: const Icon(Icons.admin_panel_settings, color: Colors.white),
        ),
        const SizedBox(height: 16),
        Text(
          'Create Admin Account',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: const Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Set up administrator credentials and assign company details.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: const Color(0xFF475569),
          ),
        ),
      ],
    );
  }
}

class AdminSignupFormCard extends StatelessWidget {
  const AdminSignupFormCard({
    required this.formKey,
    required this.vm,
    required this.onSubmit,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final CreateAdminVm vm;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x140F172A),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              _AdminInputField(
                controller: vm.controllers[UserString.firstName]!,
                label: 'First Name',
                hint: 'Enter first name',
                icon: Icons.badge_outlined,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'First name is required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              _AdminInputField(
                controller: vm.controllers[UserString.lastName]!,
                label: 'Last Name',
                hint: 'Enter last name',
                icon: Icons.person_outline,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Last name is required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              _AdminInputField(
                controller: vm.controllers[UserString.email]!,
                label: 'Email',
                hint: 'name@company.com',
                icon: Icons.alternate_email,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  final email = value?.trim() ?? '';
                  if (email.isEmpty) return 'Email is required';
                  if (!email.contains('@') || !email.contains('.')) {
                    return 'Enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              _AdminInputField(
                controller: vm.controllers[UserString.password]!,
                label: 'Password',
                hint: 'Create a strong password',
                icon: Icons.lock_outline,
                obscureText: true,
                validator: (value) {
                  if (value == null || value.length < 6) {
                    return 'Minimum 6 characters required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                value: vm.selectedRole,
                decoration: _inputDecoration('Role', 'Select admin role')
                    .copyWith(
                      prefixIcon: const Icon(Icons.workspace_premium_outlined),
                    ),
                items: const [
                  DropdownMenuItem(value: 'Admin', child: Text('Admin')),
                ],
                onChanged: vm.selectRoleFun,
              ),
              const SizedBox(height: 14),
              _AdminInputField(
                controller: vm.controllers[UserString.companyId]!,
                label: 'Company ID',
                hint: 'Enter company ID',
                icon: Icons.apartment_outlined,
                keyboardType: TextInputType.number,
                validator: (value) {
                  final companyId = value?.trim() ?? '';
                  if (companyId.isEmpty) return 'Company ID is required';
                  if (int.tryParse(companyId) == null) {
                    return 'Company ID must be numeric';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E3A8A),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: vm.loading ? null : onSubmit,
                  child: vm.loading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                      : const Text('Create Admin Account'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AdminInputField extends StatelessWidget {
  const _AdminInputField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    required this.validator,
    this.keyboardType,
    this.obscureText = false,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final String? Function(String?) validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      validator: validator,
      decoration: _inputDecoration(
        label,
        hint,
      ).copyWith(prefixIcon: Icon(icon)),
    );
  }
}

InputDecoration _inputDecoration(String label, String hint) {
  return InputDecoration(
    labelText: label,
    hintText: hint,
    filled: true,
    fillColor: const Color(0xFFF8FAFC),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFF1E3A8A), width: 1.4),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
  );
}
