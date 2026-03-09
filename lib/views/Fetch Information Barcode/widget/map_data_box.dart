import 'package:flutter/material.dart';

class MapDataBox extends StatelessWidget {
  const MapDataBox({
    super.key,
    required this.data,
    this.isEmbedded = false,
  });

  final Map<String, String> data;
  final bool isEmbedded;

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 6),
        child: Align(alignment: Alignment.centerLeft, child: Text('No data')),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      margin: EdgeInsets.only(top: isEmbedded ? 0 : 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        border: isEmbedded ? null : Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: data.entries
            .map(
              (entry) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: Text(entry.key)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        entry.value,
                        textAlign: TextAlign.right,
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
