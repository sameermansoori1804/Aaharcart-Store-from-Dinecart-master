import 'package:flutter/material.dart';
import 'package:simple_barcode_scanner/simple_barcode_scanner.dart';
import 'package:get/get.dart';
import '../../../helper/route_helper.dart';
import '../controllers/store_controller.dart';


class BarcodeScannerPage extends StatefulWidget {
  const BarcodeScannerPage({super.key});

  @override
  _BarcodeScannerPageState createState() => _BarcodeScannerPageState();
}
class _BarcodeScannerPageState extends State<BarcodeScannerPage> with SingleTickerProviderStateMixin{
  String result = 'No scan yet';
  late Animation<double> _animation;
  late AnimationController _controller;
  String? fieldKey;

  @override
  void initState() {
    super.initState();
    fieldKey = Get.arguments?['key'];

    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: false);

    _animation = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.linear,
    ));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startScan();
    });
  }

  Future<void> _startScan() async {
    String? res = await SimpleBarcodeScanner.scanBarcode(
      context,
      barcodeAppBar: const BarcodeAppBar(
        appBarTitle: 'Scan Barcode',
        centerTitle: false,
        enableBackButton: true,
        backButtonIcon: Icon(Icons.arrow_back_ios),
      ),
      isShowFlashIcon: true,
      delayMillis: 500,
      cameraFace: CameraFace.back,
      scanFormat: ScanFormat.ONLY_BARCODE,
    );

    if (!mounted) return;

    if (res != null && res != '-1') {
      setState(() {
        result = res;
      });
      if (fieldKey == "sku") {
        Get.back(result: res);
      }else{
        Get.find<StoreController>().getItemList('1', 'all', willUpdate: false,search: res ?? "");
        Get.back(); // Go back after showing the message
      }

    } else {
      Get.back(); // Go back after showing the message
      setState(() {
        result = 'Scan cancelled or failed';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Barcode Scanner')),
      body: Align(
        alignment: Alignment.center,
        child: Stack(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 200),
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.green, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return Positioned(
                  top: 200 + _animation.value * 250,
                  left: 40,
                  right: 40,
                  child: Container(
                    height: 2,
                    color: Colors.greenAccent,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}


