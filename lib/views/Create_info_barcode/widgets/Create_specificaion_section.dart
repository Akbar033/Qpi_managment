import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/viewmodels/create_barcode/BarCode_infoVm.dart';
import 'create_section_card.dart';

class CreateSpecSection extends StatelessWidget {
  const CreateSpecSection({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<InfomationBarVm>();
    if (vm.specificationsList.isEmpty) {
      return const SizedBox.shrink();
    }

    return CreateSectionCard(
      title: "Step 2: Enter Specifications",
      color: const Color(0xFFE8F5E9),
      child: Column(
        children: List.generate(vm.specificationsList.length, (index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: TextField(
              controller: vm.specControllers[index],
              decoration: InputDecoration(
                labelText: vm.specificationsList[index],
                border: const OutlineInputBorder(),
              ),
            ),
          );
        }),
      ),
    );
  }
}
