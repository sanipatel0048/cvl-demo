import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/dio/dio_client.dart';
import '../../../utils/helpers/network_manager.dart';
import '../../../utils/popups/loaders.dart';

class DashboardController extends GetxController {
  static DashboardController get instance => Get.find();
  var isLoading = false.obs;

  var fileName = ''.obs;

  Future<void> uploadFile(List<int> file, String fileName) async {
    try {
      isLoading.value = true;
      // Check internet connection
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        Loaders.errorSnackBar(
          title: 'Error',
          message: 'No internet connection',
        );
        return;
      }

      var params = dio.FormData.fromMap({
        'file': dio.MultipartFile.fromBytes(file, filename: fileName),
      });
      debugPrint(params.toString());
      var response = await DioHelper.postUploadWithAuth('/products', params);
      debugPrint("Res:$response");
      if (response['err'] == 'N') {
        Loaders.successSnackBar(title: 'Success', message: response['msg']);
        isLoading.value = false;
        fileName = '';
        this.fileName.value = '';
      } else {
        isLoading.value = false;
        //Handle Error
        Loaders.errorSnackBar(title: 'Error', message: response['msg']);
      }
    } catch (e) {
      isLoading.value = false;
      debugPrint("Error:$e");
      Loaders.errorSnackBar(
        title: 'Upload Failed',
        message: 'Something went wrong',
      );
    } finally {
      isLoading.value = false;
    }
  }
}
