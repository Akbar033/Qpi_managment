import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/viewmodels/inprogress%20preven%20Vm/inprogress_preven_Vm.dart';
import 'package:qpi_management/views/inProgess%20Preven%20Maintenance/widgets/Inprogress_widgets.dart';

class InProgressPreventive extends StatelessWidget {
  const InProgressPreventive({super.key});

  @override
  Widget build(BuildContext context) {
    return _InProgressPreventiveBody();
  }
}

class _InProgressPreventiveBody extends StatelessWidget {
  const _InProgressPreventiveBody();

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
          child: Consumer<InProgressPreventiveVm>(
            builder: (context, vm, _) {
              if (vm.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (vm.errorMessage != null) {
                return InProgressPreventiveErrorState(
                  message: vm.errorMessage!,
                  onRetry: vm.fetchinProgresItems,
                );
              }
              if (vm.inProgresItems.isEmpty) {
                return const InProgressPreventiveEmptyState();
              }
              return Column(
                children: [
                  InProgeressPreventiveHeader(total: vm.inProgresItems.length),
                  const SizedBox(height: 14),
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: vm.fetchinProgresItems,
                      child: ListView.builder(
                        itemCount: vm.inProgresItems.length,
                        itemBuilder: (context, index) {
                          final item = vm.inProgresItems[index];
                          return InProgressPreventiveCard(item: item);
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
