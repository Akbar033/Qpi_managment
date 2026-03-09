import 'package:barcode_widget/barcode_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/viewmodels/create_barcode/BarCode_infoVm.dart';
import '../../Create_info_barcode/widgets/create_section_card.dart';

class CreateBarcodeSection extends StatelessWidget {
  const CreateBarcodeSection({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<InfomationBarVm>();

    return CreateSectionCard(
      title: "Step 3: Generate Barcode",
      color: const Color(0xFFFFF3E0),
      child: Column(
        children: [
          TextField(
            controller: vm.barcodeController,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(
              labelText: 'Barcode Number',
              hintText: 'Numbers only',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 12),

          ElevatedButton.icon(
            onPressed: vm.addMoreInfo,
            icon: const Icon(Icons.add),
            label: const Text("Add Extra Information"),
          ),

          ...List.generate(vm.infoController.length, (index) {
            return Padding(
              padding: const EdgeInsets.only(top: 10),
              child: TextField(
                controller: vm.infoController[index],
                decoration: InputDecoration(
                  labelText: "Information ${index + 1}",
                  border: const OutlineInputBorder(),
                ),
              ),
            );
          }),

          AnimatedSwitcher(
            duration: const Duration(milliseconds: 180),
            child: (vm.savedBarcodeForPreview != null &&
                    vm.savedBarcodeForPreview!.isNotEmpty)
                ? Padding(
                    key: ValueKey(vm.savedBarcodeForPreview),
                    padding: const EdgeInsets.only(top: 16),
                    child: BarcodeWidget(
                      barcode: Barcode.code128(),
                      data: vm.savedBarcodeForPreview!,
                      width: 260,
                      height: 90,
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
