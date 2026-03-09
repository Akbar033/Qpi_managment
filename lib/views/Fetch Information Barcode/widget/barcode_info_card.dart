import 'package:barcode_widget/barcode_widget.dart';
import 'package:flutter/material.dart';
import 'package:qpi_management/views/Fetch%20Information%20Barcode/widget/count_pill.dart';
import 'package:qpi_management/views/Fetch%20Information%20Barcode/widget/expandable_info_section.dart';

class BarcodeInfoCard extends StatelessWidget {
  const BarcodeInfoCard({
    super.key,
    required this.barcode,
    required this.itemName,
    required this.specs,
    required this.info,
  });

  final String barcode;
  final String itemName;
  final Map<String, String> specs;
  final Map<String, String> info;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.16),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              itemName,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(
              'Barcode: $barcode',
              style: const TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 14),
            if (barcode.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: BarcodeWidget(
                  data: barcode,
                  barcode: Barcode.code128(),
                  drawText: false,
                  color: const Color(0xFF0F172A),
                  height: 56,
                ),
              ),
            const SizedBox(height: 14),
            Row(
              children: [
                CountPill(
                  label: 'Specs',
                  count: specs.length,
                  color: const Color(0xFF1E3A8A),
                ),
                const SizedBox(width: 8),
                CountPill(
                  label: 'Info',
                  count: info.length,
                  color: const Color(0xFF0C4A6E),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ExpandableInfoSection(title: 'Specifications', data: specs),
            const SizedBox(height: 8),
            ExpandableInfoSection(title: 'Additional Information', data: info),
          ],
        ),
      ),
    );
  }
}
