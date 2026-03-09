import 'package:flutter/material.dart';
import 'package:qpi_management/views/Fetch%20Information%20Barcode/widget/map_data_box.dart';

class ExpandableInfoSection extends StatelessWidget {
  const ExpandableInfoSection({
    super.key,
    required this.title,
    required this.data,
  });

  final String title;
  final Map<String, String> data;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
        title: Text(
          '$title (${data.length})',
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        ),
        children: [MapDataBox(data: data, isEmbedded: true)],
      ),
    );
  }
}
