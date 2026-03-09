import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import 'package:qpi_management/viewmodels/Scan_barcode/scan_barcodeVm.dart';
import 'package:qpi_management/views/Login_view/widgets/login_background.dart';

class ScanBarcodeScreen extends StatelessWidget {
  const ScanBarcodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LoginBackground(
        child: SafeArea(
          child: Consumer<ScanBarcodeVm>(
            builder: (context, vm, _) {
              return Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: Card(
                      color: Colors.white.withValues(alpha: 0.95),
                      elevation: 16,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const _Header(),
                            const SizedBox(height: 16),
                            if (!vm.isScanned) _ScannerView(vm: vm),
                            if (vm.loading)
                              const Padding(
                                padding: EdgeInsets.all(24),
                                child: Center(child: CircularProgressIndicator()),
                              ),
                            if (vm.isScanned && !vm.loading) _ResultView(vm: vm),
                            const SizedBox(height: 14),
                            ElevatedButton.icon(
                              onPressed: vm.rescan,
                              icon: const Icon(Icons.qr_code_scanner),
                              label: const Text('Scan Again'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF0F172A),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Scan Barcode',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
        ),
        SizedBox(height: 6),
        Text(
          'Scan and view saved item details for your company.',
          style: TextStyle(fontSize: 14, color: Colors.black54),
        ),
      ],
    );
  }
}

class _ScannerView extends StatelessWidget {
  const _ScannerView({required this.vm});

  final ScanBarcodeVm vm;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 320,
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(14),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: MobileScanner(
          controller: vm.scannerController,
          onDetect: vm.ondect,
        ),
      ),
    );
  }
}

class _ResultView extends StatelessWidget {
  const _ResultView({required this.vm});

  final ScanBarcodeVm vm;

  @override
  Widget build(BuildContext context) {
    if (vm.errorMessage != null) {
      return _InfoBox(
        title: 'Not Found',
        color: const Color(0xFFFEF2F2),
        borderColor: const Color(0xFFFECACA),
        child: Text(vm.errorMessage!, style: const TextStyle(color: Colors.red)),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _InfoBox(
          title: 'Barcode',
          color: const Color(0xFFE2E8F0),
          borderColor: const Color(0xFFCBD5E1),
          child: Text(vm.barcode),
        ),
        const SizedBox(height: 10),
        _InfoBox(
          title: 'Item',
          color: const Color(0xFFDBEAFE),
          borderColor: const Color(0xFFBFDBFE),
          child: Text(vm.item ?? 'Not found'),
        ),
        if (vm.specifications != null && vm.specifications!.isNotEmpty) ...[
          const SizedBox(height: 10),
          _MapBox(title: 'Specifications', data: vm.specifications!),
        ],
        if (vm.info != null && vm.info!.isNotEmpty) ...[
          const SizedBox(height: 10),
          _MapBox(title: 'Additional Information', data: vm.info!),
        ],
      ],
    );
  }
}

class _MapBox extends StatelessWidget {
  const _MapBox({required this.title, required this.data});

  final String title;
  final Map<String, String> data;

  @override
  Widget build(BuildContext context) {
    return _InfoBox(
      title: title,
      color: const Color(0xFFF8FAFC),
      borderColor: const Color(0xFFE2E8F0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: data.entries.map((e) => Text('${e.key}: ${e.value}')).toList(),
      ),
    );
  }
}

class _InfoBox extends StatelessWidget {
  const _InfoBox({
    required this.title,
    required this.child,
    required this.color,
    required this.borderColor,
  });

  final String title;
  final Widget child;
  final Color color;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          child,
        ],
      ),
    );
  }
}
