import 'package:cvl/common/widgets/containers/rounded_container.dart';
import 'package:cvl/utils/popups/loaders.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../common/widgets/layouts/sidebars/sidebar_controller.dart';
import '../../../../common/widgets/layouts/templates/custom_card.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../controllers/dashboard_controller.dart';

class DashboardDesktop extends StatelessWidget {
  const DashboardDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    final menuController = Get.find<SidebarController>();
    final dashboardController = Get.find<DashboardController>();

    FilePickerResult? result;

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(Sizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            spacing: Sizes.md,
            children: [
              GridView.extent(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                scrollDirection: Axis.vertical,
                maxCrossAxisExtent: MediaQuery.of(context).size.width < 350
                    ? 180
                    : 160,
                crossAxisSpacing: 25,
                mainAxisSpacing: 25,
                childAspectRatio: 1.2,
                children: [
                  InkWell(
                    onTap: () {
                      menuController.menuOnTap(context, Routes.productList);
                    },
                    child: CustomCard(
                      backgroundColor: LColors.white,
                      image: Images.productListImage,
                      title: 'Product List',
                    ),
                  ),
                ],
              ),
              RoundedContainer(
                backgroundColor: Colors.grey.shade100,
                padding: const EdgeInsets.symmetric(vertical: Sizes.md),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    /// Upload Section Card
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(Sizes.md),
                      ),
                      elevation: 3,
                      child: Padding(
                        padding: const EdgeInsets.all(Sizes.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.file_open_outlined,
                              size: 48,
                              color: LColors.primary,
                            ),
                            const SizedBox(height: Sizes.sm),
                            Text(
                              "Upload Inbound File",
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: LColors.black,
                                  ),
                            ),
                            const SizedBox(height: Sizes.sm),

                            /// Select File Button
                            SizedBox(
                              width: 220,
                              child: ElevatedButton.icon(
                                icon: const Icon(
                                  Iconsax.folder_open,
                                  color: Colors.black,
                                ),
                                onPressed: () async {
                                  result = await FilePicker.platform.pickFiles(
                                    type: FileType.custom,
                                    allowedExtensions: ['xls', 'xlsx'],
                                  );

                                  if (result != null) {
                                    dashboardController.fileName.value =
                                        result!.files.first.name;
                                  } else {
                                    debugPrint("User canceled the picker");
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: LColors.white,
                                  foregroundColor: LColors.black,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      Sizes.sm,
                                    ),
                                    side: const BorderSide(
                                      color: Colors.black,
                                      width: 1,
                                    ),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                    horizontal: Sizes.md,
                                  ),
                                ),
                                label: const Text("Select Inbound File"),
                              ),
                            ),

                            /// Selected File Name
                            Obx(() {
                              return AnimatedSwitcher(
                                duration: const Duration(milliseconds: 300),
                                child:
                                    dashboardController
                                        .fileName
                                        .value
                                        .isNotEmpty
                                    ? Padding(
                                        padding: const EdgeInsets.only(
                                          top: Sizes.sm,
                                        ),
                                        child: Text(
                                          dashboardController.fileName.value,
                                          key: ValueKey(
                                            dashboardController.fileName.value,
                                          ),
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      )
                                    : const SizedBox.shrink(),
                              );
                            }),

                            const SizedBox(height: Sizes.md),

                            /// Upload Button
                            Obx(() {
                              return SizedBox(
                                width: 180,
                                child: dashboardController.isLoading.value
                                    ? const Center(
                                        child: Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              CircularProgressIndicator(
                                                strokeWidth: 2,
                                              ),
                                              SizedBox(width: 10),
                                              Text(
                                                "Uploading file...",
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      )
                                    : ElevatedButton.icon(
                                        icon: const Icon(
                                          Iconsax.document_upload,
                                        ),
                                        onPressed: () {
                                          if (result != null &&
                                              dashboardController
                                                  .fileName
                                                  .isNotEmpty) {
                                            dashboardController.uploadFile(
                                              result!.files.first.bytes!,
                                              dashboardController
                                                  .fileName
                                                  .value,
                                            );
                                          } else {
                                            Loaders.warningSnackBar(
                                              title: 'Warning',
                                              message: 'Please Select File',
                                            );
                                          }
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: LColors.primary,
                                          foregroundColor: Colors.white,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              Sizes.sm,
                                            ),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 14,
                                            horizontal: Sizes.md,
                                          ),
                                        ),
                                        label: const Text("Upload File"),
                                      ),
                              );
                            }),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
