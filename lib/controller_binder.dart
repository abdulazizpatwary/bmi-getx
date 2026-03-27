import 'package:bmi_calculator/presentation/ui/controller/home_page_controller.dart';
import 'package:get/get.dart';

class ControllerBinder extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.put(HomePageController());
  }

}