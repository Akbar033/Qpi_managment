import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/viewmodels/Drop_down_Vm/Drop_down_vm.dart';

class Infowidget extends StatelessWidget {
  const Infowidget({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<DropDownVm>(context);
    return Column(
      children: [
        Text('Add Information'),
        ElevatedButton(
          onPressed: () {
            vm.addMoreInfo();
          },
          child: Text('add more info'),
        ),
        ListView.builder(
          shrinkWrap: true,
          itemCount: vm.infoController.length,
          itemBuilder: (context, index) {
            return TextField(
              controller: vm.infoController[index],
              decoration: InputDecoration(labelText: "informtion ${index + 1}"),
            );
          },
        ),
      ],
    );
  }
}
