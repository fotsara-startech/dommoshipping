import 'package:get/get.dart';
import '../../features/home/home_controller.dart';
import '../../features/services/services_controller.dart';
import '../../features/destinations/destinations_controller.dart';
import '../../features/about/about_controller.dart';
import '../../features/contact/contact_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(() => HomeController());
}

class ServicesBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(() => ServicesController());
}

class DestinationsBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(() => DestinationsController());
}

class AboutBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(() => AboutController());
}

class ContactBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(() => ContactController());
}
