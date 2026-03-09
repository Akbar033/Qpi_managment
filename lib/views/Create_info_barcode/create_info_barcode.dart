import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/enums/enum_state.dart';
import 'package:qpi_management/viewmodels/create_barcode/BarCode_infoVm.dart';
import 'package:qpi_management/views/Create_info_barcode/widgets/Create_barcode_section.dart';
import 'package:qpi_management/views/Create_info_barcode/widgets/Create_item_section.dart';
import 'package:qpi_management/views/Create_info_barcode/widgets/Create_specificaion_section.dart';
import 'package:qpi_management/views/Scan_Barcode/Scan_barcode.dart';

class CreateInfoBarcode extends StatefulWidget {
  const CreateInfoBarcode({super.key});

  @override
  State<CreateInfoBarcode> createState() => _CreateInfoBarcodeState();
}

class _CreateInfoBarcodeState extends State<CreateInfoBarcode> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<InfomationBarVm>().loadItemsForUser();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<InfomationBarVm>();
    final bool isSaving = vm.status == AppStatus.loading;
    return Scaffold(
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [],
      ),
      backgroundColor: const Color(0xFFF4F6F8),
      appBar: AppBar(title: const Text("Create Item Barcode")),
      body: Stack(
        children: [
          if (vm.isLoading)
            const Center(child: CircularProgressIndicator())
          else
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const CreateItemSection(),
                if (vm.selectedItemId != null) const CreateSpecSection(),
                if (vm.selectedItemId != null) const CreateBarcodeSection(),
                const SizedBox(height: 12),
                if (vm.errorMessage != null && vm.errorMessage!.isNotEmpty)
                  _MessageBox(
                    message: vm.errorMessage!,
                    color: Colors.red.shade50,
                    borderColor: Colors.red.shade200,
                    textColor: Colors.red.shade700,
                  ),
                if (vm.successMessage != null && vm.successMessage!.isNotEmpty)
                  _MessageBox(
                    message: vm.successMessage!,
                    color: Colors.green.shade50,
                    borderColor: Colors.green.shade200,
                    textColor: Colors.green.shade700,
                  ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  onPressed: isSaving
                      ? null
                      : () async {
                          await vm.saveDataToDatabase(
                            vm.barcodeController.text,
                          );
                        },
                  child: const Text("SAVE DATA"),
                ),
                Center(
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ScanBarcodeScreen(),
                        ),
                      );
                    },
                    child: const Text('Scan barcode'),
                  ),
                ),
              ],
            ),
          if (isSaving)
            ColoredBox(
              color: Colors.black.withValues(alpha: 0.2),
              child: const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 10),
                    Text('Saving data...'),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _MessageBox extends StatelessWidget {
  const _MessageBox({
    required this.message,
    required this.color,
    required this.borderColor,
    required this.textColor,
  });

  final String message;
  final Color color;
  final Color borderColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color,
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(message, style: TextStyle(color: textColor)),
      ),
    );
  }
}
