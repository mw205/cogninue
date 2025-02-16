import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:url_launcher/url_launcher.dart';

class ScannerView extends StatelessWidget {
  const ScannerView({super.key});
  static String id = "/Scanner";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MobileScanner(
        controller: MobileScannerController(
          detectionSpeed: DetectionSpeed.noDuplicates,
        ),
        onDetect: (barcodes) {
          final List<Barcode> barcodesList = barcodes.barcodes;
          for (var barcode in barcodesList) {
            log("BarCode found : ${barcode.rawValue}");
            _launchUrl(Uri.parse(barcode.rawValue!));
          }
        },
      ),
    );
  }

  Future<void> _launchUrl(url) async {
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }
}
