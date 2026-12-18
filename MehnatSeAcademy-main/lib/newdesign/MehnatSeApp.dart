import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mehnatse_product/newdesign/CourseInsidePage.dart';
import 'package:mehnatse_product/newdesign/CoursePurchasePage.dart';
import 'package:mehnatse_product/newdesign/LoginPage.dart';
import 'package:mehnatse_product/newdesign/ResponsiveShellPage.dart';
import 'package:mehnatse_product/newdesign/controller/mahnetcontroller.dart';




class MehnatSeApp extends StatelessWidget {
  const MehnatSeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<MehnatController>();
    return Obx(
          () => GetMaterialApp(
        title: 'MehnatSe Student 2.0',
        debugShowCheckedModeBanner: false,
        themeMode: ctrl.isDarkMode.value ? ThemeMode.dark : ThemeMode.light,
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: const Color(0xFF4F46E5),
          brightness: Brightness.light,
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: const Color(0xFF4F46E5),
          brightness: Brightness.dark,
        ),
            initialRoute: '/login',
        getPages: [
          GetPage(name: '/login', page: () =>  LoginPage()),
          GetPage(name: '/main', page: () =>  ResponsiveShellPage()),
          GetPage(name: '/purchase', page: () =>  CoursePurchasePage()),
          GetPage(name: '/payment', page: () =>  PaymentGatewayPage()),
          GetPage(name: '/course-inside', page: () =>  CourseInsidePage()),
        ],
      ),
    );
  }
}