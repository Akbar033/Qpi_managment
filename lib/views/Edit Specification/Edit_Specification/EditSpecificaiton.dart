import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/viewmodels/Edit_Specification/Edit_Specification_Vm.dart';
import 'package:qpi_management/views/Edit%20Specification/Edit_Specification/widgets/Item_Dropdown.dart';
import 'package:qpi_management/views/Edit%20Specification/Edit_Specification/widgets/Specification_Card.dart';
import 'package:qpi_management/views/Edit%20Specification/Edit_Specification/widgets/edit_spec_dialog.dart';

class EditSpecificationScreen extends StatefulWidget {
  const EditSpecificationScreen({super.key});

  @override
  State<EditSpecificationScreen> createState() =>
      _EditSpecificationScreenState();
}

class _EditSpecificationScreenState extends State<EditSpecificationScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EditSpecificaationVm>().fetchItems();
      context.read<EditSpecificaationVm>().getCompanyId();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F3F6),
      appBar: AppBar(title: const Text('Edit Specifications'), elevation: 0),
      body: Consumer<EditSpecificaationVm>(
        builder: (context, vm, _) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                ItemDropdown(vm: vm),
                const SizedBox(height: 20),

                if (vm.selectedItem != null)
                  Expanded(
                    child: ListView.builder(
                      itemCount: vm.specificationsMap[vm.selectedItem]!.length,
                      itemBuilder: (context, index) {
                        final spec =
                            vm.specificationsMap[vm.selectedItem]![index];

                        return SpecificationCard(
                          title: spec,
                          onEdit: () {
                            showEditSpecDialog(
                              context: context,
                              itemName: vm.selectedItem!,
                              index: index,
                              oldValue: spec,
                            );
                          },
                        );
                      },
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
