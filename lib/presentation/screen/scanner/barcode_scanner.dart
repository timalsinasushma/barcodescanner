import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class BarcodeScannerScreen extends StatefulWidget {
  const BarcodeScannerScreen({super.key});

  @override
  State<BarcodeScannerScreen> createState() => _BarcodeScannerScreenState();
}

class _BarcodeScannerScreenState extends State<BarcodeScannerScreen> {
  bool isScanned = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan Product Barcode'),
      ),
      body: MobileScanner(
        onDetect: (barcodeCapture) {
          if (isScanned) return;

          final String? code =
              barcodeCapture.barcodes.first.rawValue;

          if (code != null) {
            isScanned = true;

            Navigator.pop(context, code);
          }
        },
      ),
    );
  }
}
