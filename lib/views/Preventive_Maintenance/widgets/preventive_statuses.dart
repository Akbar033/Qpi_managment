import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/enums/miantenance/maintenance_enum.dart';
import 'package:qpi_management/viewmodels/PreventiveVm/PreventiveVm.dart';

class PreventiveStatuses extends StatelessWidget {
  const PreventiveStatuses({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text('Maintenance Status'),
        _MaintenanceStatusGroup(),
        SizedBox(height: 8),
        Text('Machine Stop'),
        _MachineStopGroup(),
      ],
    );
  }
}

class _MaintenanceStatusGroup extends StatelessWidget {
  const _MaintenanceStatusGroup();

  @override
  Widget build(BuildContext context) {
    return Selector<PreventiVm, MaintenanceStatus>(
      selector: (_, vm) => vm.selectedStatus,
      builder: (context, selected, _) {
        return Column(
          children: MaintenanceStatus.values
              .map(
                (status) => RadioListTile<MaintenanceStatus>(
                  dense: true,
                  title: Text(status.name),
                  value: status,
                  groupValue: selected,
                  onChanged: (v) => context.read<PreventiVm>().selectStatus(v!),
                ),
              )
              .toList(),
        );
      },
    );
  }
}

class _MachineStopGroup extends StatelessWidget {
  const _MachineStopGroup();

  @override
  Widget build(BuildContext context) {
    return Selector<PreventiVm, MachineStop>(
      selector: (_, vm) => vm.selectedYesNo,
      builder: (context, selected, _) {
        return Column(
          children: MachineStop.values
              .map(
                (value) => RadioListTile<MachineStop>(
                  dense: true,
                  title: Text(value.name),
                  value: value,
                  groupValue: selected,
                  onChanged: (v) => context.read<PreventiVm>().machineStatus(v!),
                ),
              )
              .toList(),
        );
      },
    );
  }
}
