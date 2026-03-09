import 'package:flutter/material.dart';
import 'package:qpi_management/views/Completed%20preven%20maintenance/completed_preven_maitenance.dart';
import 'package:qpi_management/views/Pending%20Preven%20Maintenance/pending_preven.dart';
import 'package:qpi_management/views/inProgess%20Preven%20Maintenance/inprogress_preven_maintenace.dart';

class AdminActionSection extends StatelessWidget {
  const AdminActionSection({
    super.key,
    required this.onEditSpecification,
    required this.onCreateUser,
    required this.onPreventiveMaintenance,
    required this.onAllmaintenance,
    required this.pendingCount,
    required this.completedCount,
    required this.inProgressPreventive,
  });

  final VoidCallback onEditSpecification;
  final VoidCallback onCreateUser;
  final VoidCallback onPreventiveMaintenance;
  final VoidCallback onAllmaintenance;
  final int pendingCount;
  final int completedCount;
  final int inProgressPreventive;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionHeader(),
          const SizedBox(height: 16),
          _MaintenanceStatusGrid(
            inProgressPreventive: inProgressPreventive,
            pendingCount: pendingCount,
            completedCount: completedCount,
          ),
          const SizedBox(height: 14),
          _IndustrialActionCard(
            title: 'Edit Specification',
            subtitle: 'Update machine specs, thresholds and component records.',
            icon: Icons.tune,
            badge: 'CONFIG',
            onTap: onEditSpecification,
          ),
          const SizedBox(height: 12),
          _IndustrialActionCard(
            title: 'Create User',
            subtitle: 'Onboard technicians and assign company access roles.',
            icon: Icons.badge_outlined,
            badge: 'ACCESS',
            onTap: onCreateUser,
          ),
          const SizedBox(height: 12),
          _IndustrialActionCard(
            title: 'Preventive Maintenance',
            subtitle: 'Plan checklists and log preventive execution status.',
            icon: Icons.engineering_outlined,
            badge: 'MAINT',
            onTap: onPreventiveMaintenance,
          ),
          const SizedBox(height: 12),
          _IndustrialActionCard(
            title: 'All maintenance',
            subtitle:
                'All maintenance are present here like pending, completed, in Progess',
            icon: Icons.build_outlined,
            badge: "Rocord",
            onTap: onAllmaintenance,
          ),
        ],
      ),
    );
  }
}

class _MaintenanceStatusGrid extends StatelessWidget {
  const _MaintenanceStatusGrid({
    required this.pendingCount,
    required this.completedCount,
    required this.inProgressPreventive,
  });

  final int pendingCount;
  final int completedCount;
  final int inProgressPreventive;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 1.45,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PendingPreventive()),
            );
          },
          child: _StatusTile(
            title: 'Pending',
            count: pendingCount.toString(),
            icon: Icons.pending_actions_outlined,
            background: Color(0xFFDBEAFE),
            iconColor: Color(0xFF2563EB),
            textColor: Color(0xFF1E3A8A),
          ),
        ),
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const InProgressPreventive()),
            );
          },
          child: _StatusTile(
            title: 'In Progress',
            count: inProgressPreventive.toString(),
            icon: Icons.timelapse_outlined,
            background: Color(0xFFEDE9FE),
            iconColor: Color(0xFF7C3AED),
            textColor: Color(0xFF4C1D95),
          ),
        ),
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CompletedPreventive()),
            );
          },
          child: _StatusTile(
            title: 'Completed',
            count: completedCount.toString(),
            icon: Icons.check_circle_outline,
            background: Color(0xFFDCFCE7),
            iconColor: Color(0xFF16A34A),
            textColor: Color(0xFF14532D),
          ),
        ),
      ],
    );
  }
}

class _StatusTile extends StatelessWidget {
  const _StatusTile({
    required this.title,
    required this.count,
    required this.icon,
    required this.background,
    required this.iconColor,
    required this.textColor,
  });

  final String title;
  final String count;
  final IconData icon;
  final Color background;
  final Color iconColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: iconColor, size: 20),
          Text(
            count,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.w700,
              fontSize: 19,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              color: textColor.withValues(alpha: 0.85),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Operations Control',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Select a module to manage equipment data and workforce workflows.',
            style: TextStyle(color: Color(0xFFCBD5E1), fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _IndustrialActionCard extends StatelessWidget {
  const _IndustrialActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.badge,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String badge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: const Color(0xFFF8FAFC),
            border: Border.all(color: const Color(0xFFCBD5E1)),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Color(0xFF475569),
                        fontSize: 13,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  badge,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
