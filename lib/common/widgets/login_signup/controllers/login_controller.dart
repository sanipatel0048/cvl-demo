import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';

import '../../../../routes/routes.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/dio/dio_client.dart';
import '../../../../utils/helpers/network_manager.dart';
import '../../../../utils/popups/full_screen_loader.dart';
import '../../../../utils/popups/loaders.dart';
import '../models/login_model.dart';

class LoginController extends GetxController {
  static LoginController get instance => Get.find();
  final hidePassword = true.obs;
  final localStorage = GetStorage();

  final username = TextEditingController();
  final password = TextEditingController();
  final loginFormKey = GlobalKey<FormState>();
  final FocusNode focusNode = FocusNode();

  @override
  void dispose() {
    focusNode.dispose;
    super.dispose();
  }

  Future<void> userSignIn(BuildContext context) async {
    try {
      // Start Loading
      FullScreenLoader.openLoadingDialog(
        context,
        'Logging you in..',
        Images.docerAnimation,
      );

      // Check internet connection
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        FullScreenLoader.stopLoading(context);
        Loaders.errorSnackBar(
          title: 'Error',
          message: 'No internet connection',
        );
        return;
      }
      //Form Validation
      if (loginFormKey.currentState!.validate()) {
        final params = {
          'username': username.text.trim(),
          'password': password.text.trim(),
        };
        final response = await DioHelper.post('/login/admin', params);
        if (response['err'] == 'N') {
          final loginModel = LoginModel.fromJson(response);
          if (loginModel.err == 'N' && loginModel.msg == 'Login Successfully') {
            localStorage.write('token', loginModel.token);
            localStorage.write('userId', loginModel.id);
            localStorage.write('userType', loginModel.type);
            // Get.offAllNamed(Routes.dashboard);
            username.clear();
            password.clear();

            context.go(Routes.dashboard);
          }
        }
      }
    } catch (e) {
      debugPrint('Error:$e');
    } finally {
      FullScreenLoader.stopLoading(context);
    }
  }
}
