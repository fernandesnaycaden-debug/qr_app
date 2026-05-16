import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScanQRCode extends StatefulWidget {
  const ScanQRCode({super.key});

  @override
  State<ScanQRCode> createState() => _ScanQRCodeState();
}

class _ScanQRCodeState extends State<ScanQRCode> {
  String qrResult = 'Scanned Data Will Appear Here';
  bool isScanning = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scanner')),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: isScanning 
              ? MobileScanner(
                  onDetect: (capture) {
                    final List<Barcode> barcodes = capture.barcodes;
                    for (final barcode in barcodes) {
                      setState(() {
                        qrResult = barcode.rawValue ?? "No Data found";
                        isScanning = false; // Stop scanning after success
                      });
                    }
                  },
                )
              : Container(
                  color: Colors.black12,
                  child: const Center(child: Text("Camera Paused")),
                ),
          ),
          Expanded(
            flex: 1,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Text(qrResult, textAlign: TextAlign.center),
                ),
                ElevatedButton(
                  onPressed: () => setState(() => isScanning = true),
                  child: const Text('Start Scanning'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}