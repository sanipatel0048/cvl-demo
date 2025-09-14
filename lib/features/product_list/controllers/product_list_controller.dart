import 'dart:io';

import 'package:barcode/barcode.dart';
import 'package:cvl/utils/constants/api_constants.dart';
import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:universal_html/html.dart' as html;

import '../../../utils/dio/dio_client.dart';
import '../../../utils/helpers/helper_functions.dart';
import '../../../utils/helpers/network_manager.dart';
import '../../../utils/popups/loaders.dart';
import '../models/product_model.dart';

class ProductListController extends GetxController {
  static ProductListController get instance => Get.find();
  var productList = <ProductModel>[].obs; // Observable list for Customer data
  var customProductList =
      <ProductModel>[].obs; // Observable list for Customer data

  var ponoList = <String>[].obs;
  var selectedPono = ''.obs;
  var currentPage = 1.obs; // Current page for pagination
  var totalDataCount = 0.obs; // Observable for total data count
  var isLoading = false.obs;
  var pageLimit = 100.obs; //retrieve page limit
  var scannedCode = ''.obs;
  var ponoCode = ''.obs;
  var dateDetail = ''.obs;

  List<int> pageLimitOptions = [100]; // Page limit options

  final searchTextController = TextEditingController();
  final statusTextController = TextEditingController();
  final weightController = TextEditingController();

  var isSubmitting = false.obs;

  var closeDialog = false.obs;
  final isWaitingForWeight = false.obs;
  var isExporting = false.obs;

  @override
  void onInit() {
    searchTextController.clear();
    statusTextController.clear();
    super.onInit();
  }

  Future<void> fetchData() async {
    debugPrint("Fetching Data Refresh List");
    searchTextController.clear();
    statusTextController.clear();
    try {
      isLoading.value = true;
      productList.clear();
      // Check internet connection
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        Loaders.errorSnackBar(
          title: 'Error',
          message: 'No internet connection',
        );
        return;
      }

      var response = await DioHelper.getWithAuth(
        '/products/getProducts?page=${currentPage.value}&limit=100',
      );

      if (response.isNotEmpty) {
        totalDataCount.value = response['total'];
        List<dynamic> products = response['products'] as List;

        productList.assignAll(
          products.map((product) => ProductModel.fromJson(product)).toList(),
        );
        isLoading.value = false;
      } else {
        isLoading.value = false;
        //Handle Error
        Loaders.errorSnackBar(
          title: 'Error',
          message: response['msg'] ?? 'Try after some time',
        );
      }
    } catch (e) {
      isLoading.value = false;
      debugPrint(e.toString());
    }
  }

  Future<List<ProductModel>> fetchAllProducts() async {
    List<ProductModel> allProducts = [];
    int page = 1;
    int limit = 100; // you can adjust this
    bool hasMore = true;

    try {
      while (hasMore) {
        var response = await DioHelper.getWithAuth(
          '/products/getProducts?page=$page&limit=$limit',
        );

        if (response.isNotEmpty) {
          List<dynamic> products = response['products'] as List;
          allProducts.addAll(
            products.map((product) => ProductModel.fromJson(product)).toList(),
          );

          int totalPages = response['totalPages'] ?? 1;
          hasMore = page < totalPages;
          page++;
        } else {
          hasMore = false;
        }
      }
    } catch (e) {
      debugPrint("Error fetching all products: $e");
    }

    return allProducts;
  }

  Future<List<ProductModel>> fetchAllProductsForExcelExport() async {
    List<ProductModel> allProducts = [];

    try {
      var response = await DioHelper.getWithAuth(
        '/products/getProducts?page=&limit=',
      );
      if (response.isNotEmpty) {
        List<dynamic> products = response['products'] as List;
        allProducts.addAll(
          products.map((product) => ProductModel.fromJson(product)).toList(),
        );
      } else {
        debugPrint("Error fetching all products");
      }
    } catch (e) {
      debugPrint("Error fetching all products: $e");
    }

    return allProducts;
  }

  Future<void> submitData(String scannerCode) async {
    if (weightController.text.isEmpty) {
      Loaders.errorSnackBar(title: "Error", message: "enter weight first!");
      return;
    }
    try {
      // Check internet connection
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        Loaders.errorSnackBar(
          title: 'Error',
          message: 'No internet connection',
        );
        return;
      }
      var params = {
        "waybill": scannerCode.toString().toUpperCase(),
        "GW": weightController.text,
        "scanned": true,
      };
      isSubmitting.value = true;
      debugPrint(params.toString());
      var response = await DioHelper.putWithAuth('/products/waybill', params);
      debugPrint("result:$response");
      if (response['err'] == 'N') {
        debugPrint('success');
        Loaders.successSnackBar(
          title: 'Success',
          message: response['msg'] ?? 'Successfully submitted',
        );
        debugPrint('suc1');
        isWaitingForWeight.value = false;
        scannedCode.value = '';
        weightController.clear();
        customProductList.clear();
        closeDialog.value = true;

        debugPrint(isWaitingForWeight.value.toString());
        fetchData();
      } else {
        //Handle Error
        Loaders.errorSnackBar(
          title: 'Error',
          message: response['msg'] ?? 'Try after some time',
        );
      }
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> fetchProduct(BuildContext context, String scannedProduct) async {
    try {
      customProductList.clear();

      // Check internet connection
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        Loaders.errorSnackBar(
          title: 'Error',
          message: 'No internet connection',
        );
        return;
      }

      var response = await DioHelper.getWithAuth(
        '/products/getWaybill/$scannedProduct',
      );
      if (response['err'] == 'N') {
        List<dynamic> products = response['products'] as List;
        debugPrint(products.toString());

        customProductList.assignAll(
          products.map((product) => ProductModel.fromJson(product)).toList(),
        );
        if (products.first['scanned'] == true) {
          closeDialog.value = true;

          scannedCode.value = '';
          weightController.clear();
          customProductList.clear();
          closeDialog.value = true;

          Loaders.errorSnackBar(
            title: 'Already Scanned',
            message: 'This product has already been scanned',
          );
        } else {
          scannedCode.value = scannedProduct;
          closeDialog.value = false;
          ponoCode.value = products.first['PONO'];

          dateDetail.value = products.first['createdAt'];

          generateProductLabel(products.first);

          isWaitingForWeight.value = true;
          debugPrint(isWaitingForWeight.value.toString());
        }
      } else {
        //Handle Error
        Loaders.errorSnackBar(
          title: 'Error',
          message: response['msg'] ?? 'Try after some time',
        );
      }
    } catch (e) {
      isLoading.value = false;
      debugPrint('fetchPono error: $e');
    }
  }

  Future<void> searchQuery(String query, String status) async {
    try {
      isLoading.value = true;
      if (productList.isNotEmpty) {
        productList.clear();
      }

      // Check internet connection
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        Loaders.errorSnackBar(
          title: 'Error',
          message: 'No internet connection',
        );
        return;
      }
      var endPoint =
          '/products/getProducts?page=${currentPage.value}&limit=100';
      debugPrint(endPoint);
      var response = await DioHelper.getWithAuth(endPoint);

      if (response.isNotEmpty) {
        totalDataCount.value = response['total'];
        List<dynamic> customers = response['products'] as List;

        productList.assignAll(
          customers.map((product) => ProductModel.fromJson(product)).toList(),
        );
        isLoading.value = false;
      } else {
        isLoading.value = false;
        //Handle Error
        Loaders.errorSnackBar(
          title: 'Error',
          message: response['msg'] ?? 'Try after some time',
        );
      }
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      debugPrint(e.toString());
    }
  }

  void onPageLimitChanged(int? limit) {}

  // Method to handle page change
  void onChangePage(int page, String text, String status) {
    currentPage.value = page; // Update current page
    searchQuery(text.isEmpty ? '' : text, status);
  }

  Future<void> generateProductLabel(Map<String, dynamic> product) async {
    final pdf = pw.Document();

    // Create barcode
    final bc = Barcode.code128();
    final bcSvg = bc.toSvg(product['SunFireEAN'] ?? '', width: 150, height: 60);

    final fourBySixInch = PdfPageFormat(
      4 * PdfPageFormat.inch, // 4 inch width
      6 * PdfPageFormat.inch, // 6 inch height
      // marginAll: 0.2 * PdfPageFormat.inch, // optional margin (0.2 inch)
    );
    pdf.addPage(
      pw.Page(
        pageFormat: fourBySixInch,
        margin: pw.EdgeInsets.only(left: 10, right: 6, top: 10, bottom: 6),
        build: (context) {
          return pw.Center(
            child: pw.Container(
              width: double.infinity,
              height: double.infinity,
              child: pw.Column(
                children: [
                  pw.SizedBox(height: 4),
                  // ===== Table Layout =====
                  pw.Table(
                    border: pw.TableBorder.all(width: 0.5),
                    children: [
                      pw.TableRow(
                        children: [
                          pw.Container(
                            padding: pw.EdgeInsets.all(12),
                            alignment: pw.Alignment.center,
                            // Merge across 2 columns
                            child: pw.Align(
                              alignment: pw.Alignment.center,
                              child: pw.Container(
                                height: 60,
                                width: 150,
                                child: pw.SvgImage(svg: bcSvg),
                              ),
                            ),
                          ),
                          // Empty cell (to merge columns)
                          pw.Container(),
                        ],
                      ),
                    ],
                  ),
                  pw.Table(
                    border: pw.TableBorder.all(width: 0.5),
                    columnWidths: {
                      0: pw.FlexColumnWidth(6),
                      1: pw.FlexColumnWidth(6),
                    },
                    children: [
                      row1("MFD:\n \n", product['MFD'] ?? ''),
                      row1("Product Name:\n \n", '${product['ProductName']}'),
                      row1("Net Qty:", product['NetQty']?.toString() ?? ''),
                      row2(
                        "MRP(Maximum \nRetails Price):",
                        "${product['MRP'] ?? ''}/-",
                      ),
                      row3(
                        "Imported By:",
                        "CVL Innovations Private Limited\nCustomer service\nShop No.:321-Rise-on Plaza near Sarthana Jakatnaka, Surat, Gujarat, India - 395006",
                      ),
                      row("Country of Origin", "CHINA"),
                      row(
                        "For Consumer\nComplaints:",
                        "+91 6354712469\nsupport@cvlinnovation.com",
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );

    // Print dialog
    await Printing.layoutPdf(
      format: fourBySixInch,
      usePrinterSettings: true,
      onLayout: (format) async => pdf.save(),
    );
  }

  pw.TableRow row(String label, String value) {
    return pw.TableRow(
      children: [
        pw.Container(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text(label, style: pw.TextStyle(fontSize: 10)),
        ),
        pw.Container(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text(value, style: pw.TextStyle(fontSize: 10)),
        ),
      ],
    );
  }

  pw.TableRow row1(String label, String value) {
    return pw.TableRow(
      children: [
        pw.Container(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text(
            label,
            style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
          ),
        ),
        pw.Container(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text(value, style: pw.TextStyle(fontSize: 18)),
        ),
      ],
    );
  }

  pw.TableRow row2(String label, String value) {
    return pw.TableRow(
      children: [
        pw.Container(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text(label, style: pw.TextStyle(fontSize: 10)),
        ),
        pw.Container(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text(
            value,
            style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
          ),
        ),
      ],
    );
  }

  pw.TableRow row3(String label, String value) {
    return pw.TableRow(
      children: [
        pw.Container(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text(
            label,
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
        ),
        pw.Container(
          padding: pw.EdgeInsets.all(4),
          child: pw.Text(value, style: pw.TextStyle(fontSize: 10)),
        ),
      ],
    );
  }

  Future<void> onExportPressed() async {
    try {
      isExporting.value = true;
      downloadFileFromUrl(
        '$fileUrl/home/ssvl_svl_server_test/Projects/CVLERP/src/exports/products.xlsx',
        fileName: 'Products.xlsx',
      );
    } finally {
      isExporting.value = false;
    }
  }

  Future<void> exportToExcel(List<ProductModel> allProducts) async {
    final excel = Excel.createExcel();
    excel.rename('Sheet1', 'Products');
    final sheet = excel['Products'];

    // Header Row
    sheet.appendRow([
      TextCellValue('S.No'),
      TextCellValue('HS Code (8-digit)'),
      TextCellValue('Item Description'),
      TextCellValue('BCD %'),
      TextCellValue('SWS % (usually 10% of BCD)'),
      TextCellValue('AIDC (rate)'),
      TextCellValue('AIDC Type (% or ₹/unit)'),
      TextCellValue('Health Cess % (if any)'),
      TextCellValue('Compensation Cess % (if any)'),
      TextCellValue('IGST %'),
      TextCellValue('Preferential Scheme(FTA/CEPA)'),
      TextCellValue('Notification Ref(s)'),
      TextCellValue('Effective Date (YYYY-MM-DD)'),
    ]);

    // Data Rows
    for (int i = 0; i < allProducts.length; i++) {
      final product = allProducts[i];
      sheet.appendRow([
        IntCellValue(i + 1),
        TextCellValue(product.cTHVal.toString()),
        TextCellValue(product.itcDesc.toString()),
        TextCellValue(product.bcdRate.toString()),
        TextCellValue(''),
        TextCellValue(product.aidcRate.toString()),
        TextCellValue(''),
        TextCellValue(product.hlthRate.toString()),
        TextCellValue(product.cessRate.toString()),
        TextCellValue(product.igstRate.toString()),
        TextCellValue(''),
        TextCellValue(''),
        TextCellValue(
          HelperFunctions.getFormattedDate(
            DateTime.parse(product.updatedAt.toString()),
          ),
        ),
      ]);
    }

    final fileBytes = excel.encode();

    if (fileBytes == null) return;

    if (GetPlatform.isWeb) {
      // 🔹 Web download
      final blob = html.Blob([fileBytes]);
      final url = html.Url.createObjectUrlFromBlob(blob);
      final _ = html.AnchorElement(href: url)
        ..setAttribute("download", "ProductList.xlsx")
        ..click();
      html.Url.revokeObjectUrl(url);
    } else {
      // 🔹 Mobile/Desktop save
      final dir = await getApplicationDocumentsDirectory();
      final file = File("${dir.path}/ProductList.xlsx")
        ..createSync(recursive: true)
        ..writeAsBytesSync(fileBytes);
      Get.snackbar("Export", "File saved at: ${file.path}");
    }
  }

  Future<void> downloadFileFromUrl(String url, {String? fileName}) async {
    final anchor = html.AnchorElement(href: url)
      ..download = fileName ?? url.split('/').last
      ..target = '_blank'; // open in new tab
    // Programmatically click to trigger download
    anchor.click();
  }
}
