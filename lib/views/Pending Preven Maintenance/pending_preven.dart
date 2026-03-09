import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/viewmodels/Pending_Preventive/pending_preventive_vm.dart';
import 'package:qpi_management/views/Pending%20Preven%20Maintenance/widgets/pending_preventive_widgets.dart';

class PendingPreventive extends StatelessWidget {
  const PendingPreventive({super.key});

  @override
  Widget build(BuildContext context) {
    return const _PendingPreventiveBody();
  }
}

class _PendingPreventiveBody extends StatelessWidget {
  const _PendingPreventiveBody();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text('Pending Preventive Maintenance'),
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Consumer<PendingPreventiveVm>(
            builder: (context, vm, _) {
              if (vm.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (vm.errorMessage != null) {
                return PendingPreventiveErrorState(
                  message: vm.errorMessage!,
                  onRetry: vm.fetchPendingItems,
                );
              }
              if (vm.pendingItems.isEmpty) {
                return const PendingPreventiveEmptyState();
              }
              return Column(
                children: [
                  PendingPreventiveHeader(total: vm.pendingItems.length),
                  const SizedBox(height: 14),
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: vm.fetchPendingItems,
                      child: ListView.builder(
                        itemCount: vm.pendingItems.length,
                        itemBuilder: (context, index) {
                          final item = vm.pendingItems[index];
                          return PendingPreventiveCard(item: item);
                          //here we will pass the delete function to the card and call it when user tap on delete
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
