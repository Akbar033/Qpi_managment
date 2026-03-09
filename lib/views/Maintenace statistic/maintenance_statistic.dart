import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/viewmodels/Completed%20preven%20maintenance/completed_preven_vm.dart';
import 'package:qpi_management/viewmodels/Pending_Preventive/pending_preventive_vm.dart';

class MaintenanceStatistic extends StatelessWidget {
  const MaintenanceStatistic({super.key});

  @override
  Widget build(BuildContext context) {
    final pendVm = Provider.of<PendingPreventiveVm>(context);

    final completedVm = Provider.of<CompletedPrevenVM>(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text('Maintenanace Statistics', style: TextStyle(color: Colors.blue)),
          SizedBox(height: 20),
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
          ),
          SizedBox(height: 10),
          MaintenanceCard(
            title: 'pending Maintenance',
            count: pendVm.pendingItems.length ?? 100,
            cardColor: CupertinoColors.systemYellow,
            iconColor: Colors.red,
            icon: Icons.pending_actions_outlined,
          ),
          MaintenanceCard(
            title: 'completed Maintenace',
            count: completedVm.completedItems.length ?? 100,
            cardColor: Colors.green,
            iconColor: Colors.white,
            icon: Icons.check_circle_outline,
          ),
        ],
      ),
    );
  }
}

class MaintenanceCard extends StatelessWidget {
  final Color cardColor;
  final Color iconColor;
  final IconData icon;
  final String title;
  final int count;
  const MaintenanceCard({
    super.key,
    required this.title,
    required this.count,
    required this.cardColor,
    required this.iconColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: cardColor,
      margin: EdgeInsets.all(10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(radius: 24, backgroundColor: Colors.blue),
            Icon(icon, color: iconColor, size: 24),
            SizedBox(height: 8),
            Text(
              count.toString(),
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
