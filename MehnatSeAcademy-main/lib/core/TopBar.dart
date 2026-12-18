import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  static const String phone = '09336450213';
  static const String email = 'mehnatse36@gmail.com';

  static final Uri instagramUrl =
  Uri.parse('https://www.instagram.com/mehnatse36/');

  // Replace this with your actual Facebook profile/page URL.
  static final Uri facebookUrl =
  Uri.parse('https://www.facebook.com/profile.php?id=61591003143933');

  static final Uri phoneUrl = Uri.parse('tel:$phone');
  static final Uri emailUrl = Uri.parse('mailto:$email');

  Future<void> _openUrl(Uri url) async {
    if (await canLaunchUrl(url)) {
      await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      color: const Color(0xff1d2232),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool isMobile = constraints.maxWidth < 700;

          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 16 : 120,
            ),
            child: Row(
              children: [
                // Phone
                InkWell(
                  onTap: () => _openUrl(phoneUrl),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.phone,
                        color: Colors.amber,
                        size: 18,
                      ),
                      SizedBox(width: 8),
                      Text(
                        phone,
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),

                if (!isMobile) ...[
                  const SizedBox(width: 25),
                  Container(
                    height: 20,
                    width: 1,
                    color: Colors.grey,
                  ),
                  const SizedBox(width: 25),

                  // Email
                  InkWell(
                    onTap: () => _openUrl(emailUrl),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.email_outlined,
                          color: Colors.amber,
                          size: 18,
                        ),
                        SizedBox(width: 8),
                        Text(
                          email,
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],

                const Spacer(),

                if (!isMobile) ...[
                  const Text(
                    'Follow Us:',
                    style: TextStyle(color: Colors.white),
                  ),
                  const SizedBox(width: 15),
                ],

                // Instagram
                IconButton(
                  onPressed: () => _openUrl(instagramUrl),
                  tooltip: 'Instagram',
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 32,
                    minHeight: 32,
                  ),
                  icon: const Icon(
                    Icons.camera_alt_outlined,
                    color: Colors.white,
                    size: 18,
                  ),
                ),

                const SizedBox(width: 8),

                // Facebook
                IconButton(
                  onPressed: () => _openUrl(facebookUrl),
                  tooltip: 'Facebook',
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 32,
                    minHeight: 32,
                  ),
                  icon: const Icon(
                    Icons.facebook_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}