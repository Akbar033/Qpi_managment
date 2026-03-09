import 'package:flutter/material.dart';
import 'package:qpi_management/viewmodels/Edit_Specification/Edit_Specification_Vm.dart';

class ItemDropdown extends StatelessWidget {
  final EditSpecificaationVm vm;

  const ItemDropdown({super.key, required this.vm});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black26, offset: Offset(4, 4), blurRadius: 8),
          BoxShadow(color: Colors.white, offset: Offset(-4, -4), blurRadius: 8),
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          hint: const Text('Select Item'),
          value: vm.selectedItem,
          isExpanded: true,
          items: vm.items.map((item) {
            return DropdownMenuItem(value: item, child: Text(item));
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              vm.selectItem(value);
            }
          },
        ),
      ),
    );
  }
}
