import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/viewmodels/Completed%20preven%20maintenance/completed_preven_vm.dart';
import 'package:qpi_management/views/Completed%20preven%20maintenance/widgets/completed_preven_widgets.dart';

class CompletedPreventive extends StatelessWidget {
  const CompletedPreventive({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CompletedPrevenVM()..fetchCompletedItems(),
      child: const _CompletedPreventiveBody(),
    );
  }
}

class _CompletedPreventiveBody extends StatelessWidget {
  const _CompletedPreventiveBody();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text('Pendign Preventive Maintenance'),
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Consumer<CompletedPrevenVM>(
            builder: (context, vm, _) {
              if (vm.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (vm.errorMessage != null) {
                return CompletedPreventiveErrorState(
                  message: vm.errorMessage!,
                  onRetry: vm.fetchCompletedItems,
                );
              }
              if (vm.completedItems.isEmpty) {
                return const CompletedPreventiveEmptyState();
              }
              return Column(
                children: [
                  CompletedPreventiveHeader(total: vm.completedItems.length),
                  const SizedBox(height: 14),
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: vm.fetchCompletedItems,
                      child: ListView.builder(
                        itemCount: vm.completedItems.length,
                        itemBuilder: (context, index) {
                          final item = vm.completedItems[index];
                          return CompletedPreventiveCard(item: item);
                        },
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
