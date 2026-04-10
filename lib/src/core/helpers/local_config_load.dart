import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:laundry_driver/src/core/constants/constants.dart';
import 'package:laundry_driver/src/core/models/models.dart';

class LocalConfigLoad {
  static Future<void> load() async {
    final String response = await rootBundle.loadString(Paths.config);
    final data = json.decode(response);
    Constants.config = LocalConfiguration.fromJson(data);
  }
}
