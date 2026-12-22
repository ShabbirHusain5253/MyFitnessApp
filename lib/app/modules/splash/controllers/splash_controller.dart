import 'package:get/get.dart';
import 'package:mfa_fitness_app/app/constants/image_constant.dart';
import 'package:mfa_fitness_app/app/routes/app_pages.dart';

class SplashController extends GetxController {
  String splash = ImageConstant.splashImg;

  @override
  void onInit() {
    Future.delayed(const Duration(seconds: 3), () {
      Get.offAllNamed(Routes.WELCOME);
    });
    super.onInit();
  }
}
