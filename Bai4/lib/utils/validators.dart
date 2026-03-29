import 'package:flutter/material.dart';

class Validators {
  static String? validateDate(DateTime? date) {
    if (date == null) return 'Vui lòng chọn ngày';
    if (date.isBefore(DateTime.now().subtract(const Duration(days: 1)))) {
      return 'Ngày không hợp lệ (trong quá khứ)';
    }
    return null;
  }

  static String? validateTime(TimeOfDay? time) {
    if (time == null) return 'Vui lòng chọn giờ';
    return null;
  }
}