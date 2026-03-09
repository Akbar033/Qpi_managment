import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/viewmodels/Fetch Info Barcode Vm/fetch_info_barcode_vm.dart';
import 'package:qpi_management/views/Fetch%20Information%20Barcode/widget/barcode_info_card.dart';
import 'package:qpi_management/views/Fetch%20Information%20Barcode/widget/empty_state.dart';

class FetchInfoBarcode extends StatefulWidget {
  const FetchInfoBarcode({super.key});

  @override
  State<FetchInfoBarcode> createState() => _FetchInfoBarcodeState();
}

class _FetchInfoBarcodeState extends State<FetchInfoBarcode> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<FetchInfoBarcodeVm>().fetchInfobarcode();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<FetchInfoBarcodeVm>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Barcode Information'),
        centerTitle: true,
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0C4A6E), Color(0xFF1E3A8A), Color(0xFF334155)],
          ),
        ),
        child: SafeArea(
          child: vm.fetchedInfo.isEmpty
              ? const EmptyState()
              : ListView.builder(
                  padding: const EdgeInsets.all(14),
                  itemCount: vm.fetchedInfo.length,
                  itemBuilder: (context, index) {
                    final item = vm.fetchedInfo[index];
                    final specs =
                        (item['specifications'] as Map?)
                            ?.cast<String, String>() ??
                        <String, String>{};
                    final info =
                        (item['info'] as Map?)?.cast<String, String>() ??
                        <String, String>{};
                    final barcode = item['barcode']?.toString() ?? '';
                    final itemName = item['item']?.toString() ?? 'No item';

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: BarcodeInfoCard(
                        barcode: barcode,
                        itemName: itemName,
                        specs: specs,
                        info: info,
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
