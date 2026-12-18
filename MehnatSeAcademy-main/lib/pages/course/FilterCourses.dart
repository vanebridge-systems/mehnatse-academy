import 'package:flutter/material.dart';

class FilterCourses extends StatelessWidget {
  const FilterCourses({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text(
          "Filter courses",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w700,
            color: Color(0xff263f5a),
          ),
        ),

        const SizedBox(height: 25),

        Wrap(
          spacing: 32,
          runSpacing: 20,
          children: [
            CourseFilterCard(
              title: "Live\nCourses",
              icon: Icons.play_arrow_rounded,
              gradient: const [
                Color(0xffe93f5d),
                Color(0xffdf3857),
              ],
              iconBackground: const Color(0xffffb5bd),
              onTap: () {
                /* diagnostic logging removed for security */
              },
            ),

            CourseFilterCard(
              title: "Test\nSeries",
              icon: Icons.edit_note_rounded,
              gradient: const [
                Color(0xff2868bb),
                Color(0xff2462b5),
              ],
              iconBackground: const Color(0xffb9d5fa),
              onTap: () {
                /* diagnostic logging removed for security */
              },
            ),

            CourseFilterCard(
              title: "Recorded\nCourses",
              icon: Icons.play_arrow_rounded,
              gradient: const [
                Color(0xff35b887),
                Color(0xff32b57f),
              ],
              iconBackground: const Color(0xffb9f1dd),
              onTap: () {
                /* diagnostic logging removed for security */
              },
            ),
          ],
        ),
      ],
    );
  }
}
class CourseFilterCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Color> gradient;
  final Color iconBackground;
  final VoidCallback onTap;

  const CourseFilterCard({
    super.key,
    required this.title,
    required this.icon,
    required this.gradient,
    required this.iconBackground,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 262,
        height: 165,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradient,
          ),
        ),
        child: Stack(
          children: [

            // Subtle grid pattern
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: CustomPaint(
                  painter: GridPainter(),
                ),
              ),
            ),

            // Title
            Positioned(
              left: 20,
              top: 20,
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  height: 1.35,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),

            // Arrow
            const Positioned(
              left: 20,
              bottom: 22,
              child: Icon(
                Icons.arrow_forward,
                color: Colors.white,
                size: 28,
              ),
            ),

            // Icon
            Positioned(
              right: 22,
              bottom: 23,
              child: Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: iconBackground,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.08),
                      blurRadius: 5,
                      offset: const Offset(2, 3),
                    ),
                  ],
                ),
                child: Icon(
                  icon,
                  color: gradient.first,
                  size: 36,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.08)
      ..strokeWidth = 1;

    const double gap = 12;

    for (double x = 0; x <= size.width; x += gap) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        paint,
      );
    }

    for (double y = 0; y <= size.height; y += gap) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}