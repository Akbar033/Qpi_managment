import 'dart:developer';

import 'package:flutter/material.dart';

class DaterPickerRepo {
  DateTime? selectedDate;

  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(4000),
    );
    if (picked != null) {
      selectedDate = picked;
      log('selected date:  $selectedDate');
    }
  }
}
