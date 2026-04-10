import 'dart:io';

import 'package:flutter/material.dart';
import 'package:laundry_driver/src/config/routes/routes.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/helpers/helpers.dart';
import 'package:laundry_driver/src/core/services/services.dart';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = MyHttpOverrides();
  await LocalConfigLoad.load();
  setupGetIt();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRoutes.router,
      title: 'Laundry Driver',
      theme: LightTheme.lightTheme,
    );
    // return MaterialApp(
    //   home: ServicesManageScreen(),
    // );
  }
}
