import 'package:get/get.dart';
import 'package:mehnatse_product/controller/CourseControllerl.dart';
import 'package:mehnatse_product/controller/auth/register_controller.dart';
import 'package:mehnatse_product/repositories/CourseRepository.dart';

import '../repositories/auth/auth_repository.dart';



class AuthBinding extends Bindings {

  @override
  void dependencies() {

    Get.lazyPut<AuthRepository>(
          () => AuthRepository(),
    );
    Get.lazyPut<AuthRepository>(
          () => AuthRepository(),
    );

    Get.lazyPut<RegisterController>(
          () => RegisterController(
        repository: Get.find<AuthRepository>(),
      ),
    );
    Get.lazyPut<CourseRepository>(
          () => CourseRepository(),
    );
    Get.lazyPut<CourseController>(
          () => CourseController(
        repository: Get.find<CourseRepository>(),
      ),
    );
  }
}