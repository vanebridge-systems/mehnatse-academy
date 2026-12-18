import 'package:flutter/material.dart';
import 'package:mehnatse_product/core/widget/app_logo.dart';

import 'AppColors.dart';



class MobileNavbar extends StatelessWidget {
  const MobileNavbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,

      padding: const EdgeInsets.symmetric(
        horizontal: 18,
      ),

      color: Colors.white,

      child: Row(
        children: [

          const AppLogo(width: 125),

          const Spacer(),

          IconButton(
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },

            icon: const Icon(
              Icons.menu,
              size: 30,
              color: AppColors.dark,
            ),
          ),
        ],
      ),
    );
  }
}