import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  Future<void> _openPhone() async {
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: '9336450213',
    );

    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    }
  }

  Future<void> _openEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'mehnatse36@gmail.com',
      queryParameters: {
        'subject': 'Contact from Website',
      },
    );

    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    }
  }

  Future<void> _openLocation() async {
    final Uri mapUri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query='
          '1184,+near+Shastri+Chowk,+Barra+4,+Neemeshwar+MahaMandir+Society,'
          '+Ratan+Lal+Nagar,+Kanpur,+Uttar+Pradesh+208022',
    );

    if (await canLaunchUrl(mapUri)) {
      await launchUrl(
        mapUri,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Get Contact",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Color(0xff10152c),
          ),
        ),

        const SizedBox(height: 30),

        // PHONE
        _ContactText(
          title: "Phone:",
          value: "9336450213",
          onTap: _openPhone,
        ),

        const SizedBox(height: 18),

        // EMAIL
        _ContactText(
          title: "Email:",
          value: "mehnatse36@gmail.com",
          onTap: _openEmail,
        ),

        const SizedBox(height: 18),

        // LOCATION
        _ContactText(
          title: "Location:",
          value:
          "1184, near Shastri Chowk, Barra 4, "
              "Neemeshwar MahaMandir Society, Ratan Lal Nagar, "
              "Kanpur, Uttar Pradesh 208022",
          onTap: _openLocation,
        ),
      ],
    );
  }
}

class _ContactText extends StatelessWidget {
  final String title;
  final String value;
  final VoidCallback onTap;

  const _ContactText({
    required this.title,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(5),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 3,
        ),
        child: RichText(
          text: TextSpan(
            style: const TextStyle(
              fontSize: 15,
              color: Color(0xff65718a),
              height: 1.5,
            ),
            children: [
              TextSpan(
                text: "$title ",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: value,
                style: const TextStyle(
                  decoration: TextDecoration.underline,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}