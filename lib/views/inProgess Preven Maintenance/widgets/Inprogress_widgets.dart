import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/models/preventive_maintenance/preventive_Model.dart';
import 'package:qpi_management/viewmodels/Pending_Preventive/pending_preventive_vm.dart';

class InProgeressPreventiveHeader extends StatelessWidget {
  const InProgeressPreventiveHeader({super.key, required this.total});

  final int total;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pending Preventive Queue',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '$total open jobs require preventive action.',
            style: const TextStyle(color: Color(0xFFCBD5E1), fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class InProgressPreventiveCard extends StatelessWidget {
  const InProgressPreventiveCard({super.key, required this.item});

  final PreventiveModel item;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: const Color(0xFFF8FAFC),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: Color(0xFFCBD5E1)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    item.device,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 201, 111, 127),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'In Progress',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color.fromARGB(255, 147, 72, 120),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Model: ${item.model}',
              style: const TextStyle(color: Color(0xFF334155), fontSize: 13),
            ),
            const SizedBox(height: 4),
            Text(
              'Location: ${item.location}',
              style: const TextStyle(color: Color(0xFF334155), fontSize: 13),
            ),
            const SizedBox(height: 4),
            Text(
              'Issue: ${item.malfunctionType}',
              style: const TextStyle(color: Color(0xFF334155), fontSize: 13),
            ),
            const SizedBox(height: 4),
            Text(
              'id: ${item.id}',
              style: const TextStyle(color: Color(0xFF475569), fontSize: 12),
            ),
            //delete button here
            Consumer<PendingPreventiveVm>(
              builder: (context, vm, _) {
                return Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    onPressed: () {
                      vm.deletePendingItem(item.id);
                    },
                    icon: const Icon(
                      Icons.delete_outline_outlined,
                      color: Colors.red,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class InProgressPreventiveEmptyState extends StatelessWidget {
  const InProgressPreventiveEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'No in progress preventive records found.',
        style: TextStyle(color: Color(0xFF64748B), fontSize: 14),
      ),
    );
  }
}

class InProgressPreventiveErrorState extends StatelessWidget {
  const InProgressPreventiveErrorState({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, style: const TextStyle(color: Color(0xFFB91C1C))),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}
