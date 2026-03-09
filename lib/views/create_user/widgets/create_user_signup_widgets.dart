import 'package:flutter/material.dart';
import 'package:qpi_management/viewmodels/CreateUser/create_userVm.dart';

class CreateUserPageHeader extends StatelessWidget {
  const CreateUserPageHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFE0E7FF),
            borderRadius: BorderRadius.circular(999),
          ),
          child: const Text(
            'ADMIN ACTION',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Create Team Member Account',
          style: textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: const Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Provision a new user profile with company access and role permissions.',
          style: textTheme.bodyMedium?.copyWith(color: const Color(0xFF475569)),
        ),
      ],
    );
  }
}

class CreateUserFormCard extends StatelessWidget {
  const CreateUserFormCard({
    required this.formKey,
    required this.vm,
    required this.onSubmit,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final CreateUservm vm;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 28,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            _NameRow(vm: vm),
            const SizedBox(height: 14),
            _AdminInput(
              label: 'Work Email',
              hint: 'name@company.com',
              icon: Icons.alternate_email,
              controller: vm.form.email,
              keyboardType: TextInputType.emailAddress,
              validator: _validateEmail,
            ),
            const SizedBox(height: 14),
            _AdminInput(
              label: 'Temporary Password',
              hint: 'Minimum 6 characters',
              icon: Icons.lock_outline,
              controller: vm.form.pass,
              obscureText: true,
              validator: _validatePassword,
            ),
            const SizedBox(height: 14),
            _RoleSelector(vm: vm),
            const SizedBox(height: 24),
            _SubmitButton(onPressed: onSubmit),
          ],
        ),
      ),
    );
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Email is required';
    if (!email.contains('@') || !email.contains('.')) return 'Invalid email';
    return null;
  }

  String? _validatePassword(String? value) {
    final pass = value?.trim() ?? '';
    if ((value ?? '').length < 6) return 'At least 6 characters required';
    //how to write dolloar sign in string like this ${$}
    if (!pass.contains('%') || !pass.contains('@') || !pass.contains('&')) {
      return 'Enter Strong password with %,&,@';
    }
    return null;
  }
}

class _NameRow extends StatelessWidget {
  const _NameRow({required this.vm});

  final CreateUservm vm;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _AdminInput(
            label: 'First Name',
            hint: 'Enter first name',
            icon: Icons.person_outline,
            controller: vm.form.firestName,
            validator: (value) =>
                (value == null || value.trim().isEmpty) ? 'Required' : null,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _AdminInput(
            label: 'Last Name',
            hint: 'Enter last name',
            icon: Icons.badge_outlined,
            controller: vm.form.lastName,
            validator: (value) =>
                (value == null || value.trim().isEmpty) ? 'Required' : null,
          ),
        ),
      ],
    );
  }
}

class _RoleSelector extends StatelessWidget {
  const _RoleSelector({required this.vm});

  final CreateUservm vm;

  @override
  Widget build(BuildContext context) {
    return _AdminInput(
      label: 'Role',
      hint: 'Enter role',
      icon: Icons.workspace_premium_outlined,
      controller: vm.form.role,
      validator: (value) =>
          (value == null || value.trim().isEmpty) ? 'Required' : null,
    );
  }
}

class _SubmitButton extends StatelessWidget {
  const _SubmitButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF0F4C81),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text('Create User Account'),
      ),
    );
  }
}

class _AdminInput extends StatelessWidget {
  const _AdminInput({
    required this.label,
    required this.hint,
    required this.icon,
    required this.controller,
    required this.validator,
    this.keyboardType,
    this.obscureText = false,
  });

  final String label;
  final String hint;
  final IconData icon;
  final TextEditingController controller;
  final String? Function(String?) validator;
  final TextInputType? keyboardType;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      validator: validator,
      decoration: _decoration(label, hint).copyWith(prefixIcon: Icon(icon)),
    );
  }
}

InputDecoration _decoration(String label, String hint) {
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
      borderSide: const BorderSide(color: Color(0xFF0F4C81), width: 1.4),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
  );
}
