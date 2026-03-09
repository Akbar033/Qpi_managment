import 'package:flutter/material.dart';

class PreventiveActions extends StatelessWidget {
  const PreventiveActions({
    required this.onSubmit,
    required this.onGetCompany,
    required this.isSubmitting,
    super.key,
  });

  final VoidCallback onSubmit;
  final VoidCallback onGetCompany;
  final bool isSubmitting;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: isSubmitting ? null : onGetCompany,
            child: const Text('Load Company'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: isSubmitting ? null : onSubmit,
            child: isSubmitting
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Submit Request'),
          ),
        ),
      ],
    );
  }
}
