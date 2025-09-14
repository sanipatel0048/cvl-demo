import 'package:cvl/utils/constants/sizes.dart';
import 'package:cvl/utils/helpers/helper_functions.dart';
import 'package:cvl/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_barcode_listener/flutter_barcode_listener.dart';
import 'package:get/get.dart';

import '../../../../controllers/product_list_controller.dart';

class ScanPopup extends StatefulWidget {
  const ScanPopup({super.key});

  @override
  _ScanPopupState createState() => _ScanPopupState();
}

class _ScanPopupState extends State<ScanPopup> {
  final controller = Get.find<ProductListController>();
  final weightFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    controller.scannedCode.value = '';
    controller.weightController.clear();
    controller.dateDetail.value = '';
    controller.ponoCode.value = '';
    ever(controller.closeDialog, (value) {
      if (value == true) {
        if (!mounted) return;
        Navigator.of(context).pop(); // Close dialog
        controller.closeDialog.value = false;
        controller.scannedCode.value = '';
        controller.weightController.clear();
        controller.dateDetail.value = '';
        controller.ponoCode.value = '';
        controller.isWaitingForWeight.value = false;
        if (mounted) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => const ScanPopup(),
          );
        }
      }
    });
  }

  void handleBarcode(String barcode) {
    // If we are waiting for weight
    if (controller.isWaitingForWeight.value == true) {
      if (RegExp(r'^\d+(\.\d{1,4})?$').hasMatch(barcode)) {
        // Accept weight input
        controller.weightController.text = barcode;
        debugPrint("Weight scanned: $barcode");
        Future.delayed(Duration(milliseconds: 100), () {
          if (mounted) {
            FocusScope.of(context).requestFocus(weightFocusNode);
          }
        });
      } else {
        debugPrint("Invalid weight scan: $barcode");
      }

      return;
    }

    // If we are waiting for product
    if (barcode.length > 10) {
      controller.scannedCode.value = barcode;
      controller.fetchProduct(context, barcode.toUpperCase().toString().trim());
      debugPrint("Product scanned: $barcode");
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (weightFocusNode.canRequestFocus) {
          weightFocusNode.requestFocus();
        }
      });
    } else {
      debugPrint("Invalid product barcode: $barcode");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return BarcodeKeyboardListener(
        bufferDuration: Duration(milliseconds: 200),
        onBarcodeScanned: handleBarcode,
        child: AlertDialog(
          title: Obx(() {
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 80),
                child: Text(
                  controller.isWaitingForWeight.value == true
                      ? "Scan Product Weight"
                      : "Scan Product",
                  style: TextStyle(
                    fontSize: Sizes.lg,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          }),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: Sizes.sm,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// PONO
              if (controller.ponoCode.value.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.all(Sizes.sm),
                  child: Text(
                    "PONO : ${controller.ponoCode.value}",
                    style: const TextStyle(
                      fontSize: Sizes.lg,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

              /// Date
              if (controller.dateDetail.value.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.all(Sizes.sm),
                  child: Text(
                    "Date : ${HelperFunctions.getFormattedDate(DateTime.parse(controller.dateDetail.value))}",
                    style: const TextStyle(
                      fontSize: Sizes.lg,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              if (controller.scannedCode.value.isNotEmpty &&
                  controller.scannedCode.value.length > 10) ...[
                Padding(
                  padding: const EdgeInsets.all(Sizes.sm),
                  child: TextFormField(
                    initialValue: controller.scannedCode.value.toUpperCase(),
                    onChanged: (value) => controller.scannedCode.value = value,
                    style: TextStyle(fontSize: Sizes.lg),
                    decoration: const InputDecoration(
                      labelText: "Scanned Code",
                      border: OutlineInputBorder(),
                      labelStyle: TextStyle(fontSize: Sizes.lg),
                    ),
                  ),
                ),
              ],
              if (controller.scannedCode.value.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.all(Sizes.sm),
                  child: TextFormField(
                    controller: controller.weightController,
                    focusNode: weightFocusNode,
                    autofocus: true,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.done,
                    style: TextStyle(fontSize: Sizes.lg),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'^\d*\.?\d{0,4}'),
                      ),
                    ],
                    decoration: InputDecoration(
                      hint: Text('Enter Gross Weight'),
                      hintStyle: TextStyle(fontSize: Sizes.lg),
                      label: Text('Gross Weight'),
                      labelStyle: TextStyle(fontSize: Sizes.lg),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                controller.isWaitingForWeight.value = false;
                Navigator.pop(context);
              },
              child: Text("Close", style: TextStyle(fontSize: Sizes.lg)),
            ),
            if (controller.scannedCode.value.isNotEmpty)
              ElevatedButton(
                onPressed: () async {
                  if (controller.weightController.text.isEmpty) {
                    Loaders.errorSnackBar(
                      title: 'Error',
                      message: 'Please scan or enter weight',
                    );
                    return;
                  }
                  if (controller.weightController.text.isNotEmpty &&
                      controller.weightController.text.length > 6) {
                    Loaders.errorSnackBar(
                      title: 'Error',
                      message: 'Invalid Weight',
                    );
                    return;
                  }

                  controller.isSubmitting.value
                      ? null
                      : await controller.submitData(
                          controller.scannedCode.value,
                        );
                },
                child: controller.isSubmitting.value
                    ? SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: Sizes.sm,
                        ),
                        child: Text(
                          "Submit",
                          style: TextStyle(fontSize: Sizes.lg),
                        ),
                      ),
              ),
          ],
        ),
      );
    });
  }
}
