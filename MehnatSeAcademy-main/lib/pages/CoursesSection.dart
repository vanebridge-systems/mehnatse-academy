import 'package:flutter/material.dart';
class CoursesFooterSection extends StatelessWidget {
  const CoursesFooterSection();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Courses",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Color(0xff10152c),
          ),
        ),

        SizedBox(height: 30),

        _FooterLink("Physics"),
        _FooterLink("Chemistry"),
        _FooterLink("Math"),
        _FooterLink("SEO"),
        _FooterLink("UI/UX"),
      ],
    );
  }
}
class _FooterLink extends StatelessWidget {
  final String text;

  const _FooterLink(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 15,
          color: Color(0xff65718a),
        ),
      ),
    );
  }
}

