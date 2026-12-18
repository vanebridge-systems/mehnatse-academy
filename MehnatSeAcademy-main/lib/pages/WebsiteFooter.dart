import 'package:flutter/material.dart';
import 'package:mehnatse_product/pages/AboutSection.dart';
import 'package:mehnatse_product/pages/BottomBar.dart';
import 'package:mehnatse_product/pages/ContactSection.dart';
import 'package:mehnatse_product/pages/CoursesSection.dart';

class WebsiteFooter extends StatelessWidget {
  const WebsiteFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      color: Colors.white,
      child: Column(
        children: [
          // Main Footer
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width > 1000 ? 80 : 30,
              vertical: 70,
            ),
            child: width > 800
                ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: AboutSection()),
                const Expanded(child: CoursesFooterSection()),

                 Expanded(child: ContactSection()),
              ],
            )
                : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AboutSection(),
                const SizedBox(height: 40),
                CoursesFooterSection(),
                const SizedBox(height: 40),
                   ContactSection(),
              ],
            ),
          ),

          // Bottom Bar
          const BottomBar(),
        ],
      ),
    );
  }
}