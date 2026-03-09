import 'package:flutter/material.dart';
import 'package:qpi_management/viewmodels/PreventiveVm/PreventiveVm.dart';
import 'package:qpi_management/views/Preventive_Maintenance/widgets/preventive_actions.dart';
import 'package:qpi_management/views/Preventive_Maintenance/widgets/preventive_fields.dart';
import 'package:qpi_management/views/Preventive_Maintenance/widgets/preventive_header.dart';
import 'package:qpi_management/views/Preventive_Maintenance/widgets/preventive_statuses.dart';
import 'package:provider/provider.dart';

class PreventiveMaintenance extends StatelessWidget {
  PreventiveMaintenance({super.key});

  final _formKey = GlobalKey<FormState>();

  Future<void> _submit(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;
    final vm = context.read<PreventiVm>();
    final isSuccess = await vm.submitPreventiveRequest();
    if (!isSuccess) return;
    _formKey.currentState?.reset();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Preventive maintenance saved')),
    );
  }

  Future<void> _getCompany(BuildContext context) async {
    await context.read<PreventiVm>().fetchLoginCompanyId();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Company loaded')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        title: const Text('Preventive Maintenance'),
        backgroundColor: colors.surfaceContainerHighest,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Card(
              elevation: 2,
              color: colors.surfaceContainerLow,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const PreventiveHeader(),
                      const SizedBox(height: 16),
                      const PreventiveFields(),
                      const SizedBox(height: 16),
                      const PreventiveStatuses(),
                      const SizedBox(height: 16),
                      Selector<PreventiVm, bool>(
                        selector: (_, vm) => vm.isSubmitting,
                        builder: (context, isSubmitting, _) => PreventiveActions(
                          isSubmitting: isSubmitting,
                          onSubmit: () => _submit(context),
                          onGetCompany: () => _getCompany(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
