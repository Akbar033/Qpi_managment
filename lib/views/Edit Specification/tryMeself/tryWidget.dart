import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/viewmodels/Edit_Specification/Edit_Specification_Vm.dart';


class Trywidget extends StatefulWidget {
  const Trywidget({super.key});

  @override
  State<Trywidget> createState() => _TrywidgetState();
}

class _TrywidgetState extends State<Trywidget> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EditSpecificaationVm>().fetchItems();
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<EditSpecificaationVm>(
          builder: (context, Vm, _) => Column(
            children: [
              Text('select Item'),
              SizedBox(height: 20),
              DropdownButton<String>(
                value: Vm.selectedItem,
                hint: Text('select Item'),
                items: Vm.items.map((item) {
                  return DropdownMenuItem(value: item, child: Text(item));
                }).toList(),

                onChanged: (value) {
                  if (value != null) {
                    Vm.selectItem(value);
                  }
                },
              ),

              if (Vm.selectedItem != null)
                Expanded(
                  child: ListView.builder(
                    itemCount: Vm.specificationsMap[Vm.selectedItem]!.length,

                    itemBuilder: (context, index) {
                      final specification =
                          Vm.specificationsMap[Vm.selectedItem]![index];
                      return Card(
                        child: ListTile(
                          title: Text(specification),
                          //subtitle: Text('this is Specification'),
                          trailing: IconButton(
                            onPressed: () {
                              _showEditDialog(
                                Vm.selectedItem!,
                                index,
                                specification,
                                context,
                              );
                            },

                            icon: Icon(Icons.edit),
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _showEditDialog(
    String itemName,
    int index,
    String oldVale,
    BuildContext context,
  ) {
    final controller = TextEditingController(text: oldVale);
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          content: TextField(controller: controller),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('cancel'),
            ),
            SizedBox(width: 20),
            TextButton(
              onPressed: () {
                context.read<EditSpecificaationVm>().updateSpecification(
                  itemName: itemName,
                  index: index,
                  newValue: controller.text.trim(),
                );
                Navigator.pop(context);
              },
              child: Text('úpdate'),
            ),
          ],
        );
      },
    );
  }
}
