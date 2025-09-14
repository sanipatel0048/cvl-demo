import 'package:get/get.dart';

import '../features/dashboard/controllers/dashboard_controller.dart';
import '../features/product_list/controllers/product_list_controller.dart';
import '../utils/helpers/network_manager.dart';

class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    // --- Core Dependencies ---
    Get.lazyPut(() => NetworkManager(), fenix: true);

    Get.lazyPut(() => DashboardController(), fenix: true);
    // ---Product Module Feature Controllers
    Get.lazyPut(() => ProductListController(), fenix: true);
  }
}
