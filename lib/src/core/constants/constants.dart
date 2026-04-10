import 'package:flutter/material.dart';
import 'package:laundry_driver/src/core/models/models.dart';

export 'package:laundry_driver/src/core/constants/imgs.dart';
export 'package:laundry_driver/src/core/constants/svgs.dart';
export 'package:laundry_driver/src/core/constants/validators.dart';
export 'package:laundry_driver/src/core/constants/queries.dart';
export 'package:laundry_driver/src/core/constants/enums.dart';
export 'package:laundry_driver/src/core/constants/variables.dart';
export 'package:laundry_driver/src/core/constants/route_paths.dart';

@immutable
class Constants {
  static const String appVersion = "1.0.0";
  static late LocalConfiguration config;
  static const String appName = "Laundry Vendor";
}

@immutable
class Paths {
  static const String config = "assets/json/config.json";
}
