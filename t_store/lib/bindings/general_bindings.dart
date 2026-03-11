import 'package:get/get.dart';
import 'package:tstore/common/widgets/connect/connect_manager.dart';

class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(NetworkManager());
  }
}
