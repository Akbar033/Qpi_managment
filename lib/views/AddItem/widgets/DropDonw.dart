import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/viewmodels/Drop_down_Vm/Drop_down_vm.dart';
import 'package:qpi_management/views/AddItem/widgets/Infowidget.dart';
// Make sure your VM file is imported

class DropDownScreen extends StatelessWidget {
  const DropDownScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<DropDownVm>();

    return Scaffold(
      appBar: AppBar(title: const Text("Item & Specifications")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: vm.isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                children: [
                  const Text(
                    "Items",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),

                  /// ITEM DROPDOWN
                  DropdownButton<String>(
                    isExpanded: true,
                    value: vm.selectedItemId,
                    hint: const Text("Select Item"),
                    items: vm.itemList.map((item) {
                      return DropdownMenuItem<String>(
                        value: item['id'] as String,
                        child: Text(item['item'] as String),
                      );
                    }).toList(),
                    onChanged: vm.selectItem,
                  ),

                  const SizedBox(height: 24),
                  const Text(
                    "Specifications",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),

                  /// SPECIFICATION DROPDOWNS + TEXTFIELDS
                  ...List.generate(vm.specificationsList.length, (index) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DropdownButton<String>(
                          isExpanded: true,
                          hint: Text("Select ${vm.specificationsList[index]}"),
                          value: vm.selectedSpecDropdown[index],
                          items: [vm.specificationsList[index]].map((spec) {
                            return DropdownMenuItem<String>(
                              value: spec,
                              child: Text(spec),
                            );
                          }).toList(),
                          onChanged: (value) {
                            vm.selectSpec(index, value);
                          },
                        ),

                        const SizedBox(height: 8),

                        /// Show TextField only when spec selected
                        if (vm.selectedSpecDropdown[index] != null)
                          TextField(
                            controller: vm.specControllers[index],
                            decoration: InputDecoration(
                              labelText: vm.selectedSpecDropdown[index],
                              border: const OutlineInputBorder(),
                            ),
                          ),

                        const SizedBox(height: 19),
                      ],
                    );
                  }),

                  if (vm.selectedItemId != null) Infowidget(),
                  TextButton(
                    onPressed: () async {
                      await vm.saveDataToDatabase();
                    },
                    child: Text('save data'),
                  ),
                ],
              ),
      ),
    );
  }
}
