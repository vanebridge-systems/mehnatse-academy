import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:media_kit/media_kit.dart';
import 'package:mehnatse_product/binding/AuthBinding.dart';
import 'package:mehnatse_product/controller/auth/register_controller.dart';
import 'package:mehnatse_product/core/AppTheme.dart';
import 'package:mehnatse_product/newdesign/MehnatSeApp.dart';
import 'package:mehnatse_product/newdesign/controller/mahnetcontroller.dart';
import 'package:mehnatse_product/pages/HomePage.dart';
import 'package:mehnatse_product/repositories/auth/auth_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MediaKit.ensureInitialized();
  Get.put(MehnatController(), permanent: true);
  Get.put(RegisterController(repository: AuthRepository()), permanent: true);
  runApp(const MehnatSeApp());
}




// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       debugShowCheckedModeBanner: false,
//       initialBinding: AuthBinding(),
//       title: 'Mehnat Se Academy',
//       theme: AppTheme.light,
//       darkTheme: AppTheme.dark,
//       themeMode: ThemeMode.system,
//       home: const HomePage(),
//     );
//   }
// }
