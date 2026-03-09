import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/viewmodels/create_barcode/BarCode_infoVm.dart';
import '../../Create_info_barcode/widgets/create_section_card.dart';

class CreateItemSection extends StatelessWidget {
  const CreateItemSection({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<InfomationBarVm>();
    final bool hasItems = vm.itemList.isNotEmpty;

    return CreateSectionCard(
      title: "Step 1: Select Item",
      color: const Color(0xFFE3F2FD),
      child: DropdownButtonFormField<String>(
        value: vm.selectedItemId,
        isExpanded: true,
        decoration: const InputDecoration(
          labelText: 'Choose item',
          border: OutlineInputBorder(),
        ),
        items: vm.itemList.map((item) {
          return DropdownMenuItem<String>(
            value: item['id'] as String,
            child: Text(item['item'] as String),
          );
        }).toList(),
        onChanged: hasItems ? vm.selectItem : null,
      ),
    );
  }
}
