import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';


import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/validators/validation.dart';
import '../../controllers/login_controller.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return KeyboardListener(
      focusNode: controller.focusNode,
      autofocus: true,
      onKeyEvent: (event) async {
        if (event is KeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.enter) {
          controller.userSignIn(context);
        }
      },
      child: Form(
        key: controller.loginFormKey,
        child: AutofillGroup(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: Sizes.spaceBtwSections),
            child: Column(
              children: [
                //Username
                TextFormField(
                  controller: controller.username,
                  validator: Validator.validateUsername,
                  autofillHints: [AutofillHints.username],
                  decoration: InputDecoration(
                    labelText: Texts.username,
                    prefixIcon: Icon(Iconsax.direct_right),
                  ),
                ),
                SizedBox(height: Sizes.spaceBtwInputFields),

                //Password
                Obx(
                  () => TextFormField(
                    controller: controller.password,
                    validator:
                        (value) => Validator.validateEmptyText('Password', value),
                    obscureText: controller.hidePassword.value,
                    autofillHints: [AutofillHints.password],
                    decoration: InputDecoration(
                      labelText: Texts.password,
                      prefixIcon: Icon(Iconsax.password_check),
                      suffixIcon: IconButton(
                        onPressed:
                            () =>
                                controller.hidePassword.value =
                                    !controller.hidePassword.value,
                        icon: Icon(
                          controller.hidePassword.value
                              ? Iconsax.eye_slash
                              : Iconsax.eye,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: Sizes.spaceBtwSections),

                //Sign in button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      controller.userSignIn(context);
                    },
                    child: Text(Texts.signIn),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
