import 'package:flutter/material.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';

extension MaterialColorGen on Color {
  MaterialColor toMaterialColor() {
    return generateMaterialColor(color: this);
  }
}
