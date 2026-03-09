import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/Constants/corretiveStrings.dart';
import 'package:qpi_management/enums/miantenance/maintenance_enum.dart';
import 'package:qpi_management/viewmodels/correctiveVm/CorrectiveVm.dart';

class CorrectiveMaintenence extends StatelessWidget {
  const CorrectiveMaintenence({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<Correctivevm>(context);
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text('Corrective maintenance'),

            SizedBox(height: 10),
            TextField(
              controller: vm.controllers[CorretiveString.description],
              decoration: InputDecoration(labelText: 'description'),
            ),
            SizedBox(height: 10),
            TextField(
              controller: vm.controllers[CorretiveString.model],
              decoration: InputDecoration(labelText: 'model'),
            ),
            SizedBox(height: 10),
            TextField(
              controller: vm.controllers[CorretiveString.location],
              decoration: InputDecoration(labelText: 'location'),
            ),
            SizedBox(height: 10),
            TextField(
              controller: vm.controllers[CorretiveString.deviceName],
              decoration: InputDecoration(labelText: 'device'),
            ),
            Consumer<Correctivevm>(
              builder: (context, vm, child) {
                Text('maintenance status: ${vm.selectedStatus.name}');
                return Column(
                  children: [
                    ...MaintenanceStatus.values.map((sts) {
                      return RadioListTile<MaintenanceStatus>(
                        title: Text(sts.name),
                        value: sts,
                        groupValue: vm.selectedStatus,
                        onChanged: (value) {
                          vm.changeStatus(value!);
                        },
                      );
                    }),
                  ],
                );
              },
            ),

            SizedBox(height: 20),
            ElevatedButton(
              onPressed: vm.saveCorrMaintenance,
              child: Text('save maintenance'),
            ),
          ],
        ),
      ),
    );
  }
}

  //  deccription: controllers[CorretiveString.description]!.text,
  //     device: controllers[CorretiveString.deviceName]!.text ?? '',
  //     model: controllers[CorretiveString.model]!.text,
  //     id: genID,
  //     location: controllers[CorretiveString.location]!.text,
  //     maintenanceDate: DateTime.now(),
  //     maintenanceStatus: MaintenanceStatus.pending,