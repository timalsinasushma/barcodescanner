import 'package:barcode_scanner/presentation/screen/home/home_screen.dart';
import 'package:barcode_scanner/presentation/screen/scanner/barcode_scanner.dart';
import 'package:flutter/material.dart';


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Commerce Scanner',
      routes: {
        '/': (context) => const HomeScreen(),
        '/scanner': (context) => const BarcodeScannerScreen(),
      },
    );
  }
}
