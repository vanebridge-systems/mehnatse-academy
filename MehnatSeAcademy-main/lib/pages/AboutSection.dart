import 'package:flutter/material.dart';
import 'package:mehnatse_product/core/widget/app_logo.dart';

class AboutSection extends StatelessWidget {
  const AboutSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        AppLogo(width: 250,),
        const SizedBox(
          width: 300,
          child: Text(
            "We understand that every student has unique needs and abilities, that’s why our curriculum is designed to adapt to your needs and help you grow!",
            style: TextStyle(
              fontSize: 15,
              height: 1.7,
              color: Color(0xff65718a),
            ),
          ),
        ),

        const SizedBox(height: 28),

        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xff5149df),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: 28,
              vertical: 18,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(7),
            ),
            elevation: 0,
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Contact Us",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              SizedBox(width: 10),
              Icon(Icons.arrow_forward, size: 20),
            ],
          ),
        ),
      ],
    );
  }
}