import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/Constants/Preventive_string.dart';
import 'package:qpi_management/viewmodels/PreventiveVm/PreventiveVm.dart';

class PreventiveFields extends StatelessWidget {
  const PreventiveFields({super.key});

  String? _required(String? value) {
    if (value == null || value.trim().isEmpty) return 'Required field';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.read<PreventiVm>();
    final controllers = vm.controllers;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _InputField(
          label: 'Description',
          controller: controllers[PreventiveString.description]!,
          validator: _required,
          maxLines: 3,
        ),
        const SizedBox(height: 12),
        _InputField(
          label: 'Device Name',
          controller: controllers[PreventiveString.deviceName]!,
          validator: _required,
        ),
        const SizedBox(height: 12),
        _InputField(
          label: 'Model',
          controller: controllers[PreventiveString.model]!,
          validator: _required,
        ),
        const SizedBox(height: 12),
        _InputField(
          label: 'Location',
          controller: controllers[PreventiveString.locaiton]!,
          validator: _required,
        ),
        const SizedBox(height: 12),
        _InputField(
          label: 'Malfunction Type',
          controller: controllers[PreventiveString.malfuntionType]!,
          validator: _required,
        ),
        const SizedBox(height: 12),
        _DatePickerField(
          label: 'Maintenance Date',
          controller: controllers[PreventiveString.maintenanceDate]!,
          validator: _required,
          onTap: () => vm.pickMaintenanceDate(context),
        ),
      ],
    );
  }
}

class _InputField extends StatelessWidget {
  const _InputField({
    required this.label,
    required this.controller,
    required this.validator,
    this.maxLines = 1,
  });

  final String label;
  final TextEditingController controller;
  final String? Function(String?) validator;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        filled: true,
      ),
    );
  }
}

class _DatePickerField extends StatelessWidget {
  const _DatePickerField({
    required this.label,
    required this.controller,
    required this.validator,
    required this.onTap,
  });

  final String label;
  final TextEditingController controller;
  final String? Function(String?) validator;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      readOnly: true,
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onTap: onTap,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        filled: true,
        suffixIcon: const Icon(Icons.calendar_today_outlined),
      ),
    );
  }
}
