import 'package:flutter/material.dart';
class BottomBar extends StatelessWidget {
  const BottomBar();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: Stack(
        children: [
          // Purple background
          Container(
            color: const Color(0xff5149df),
          ),

          // Yellow left section
          ClipPath(
            clipper: _DiagonalClipper(),
            child: Container(
              width: MediaQuery.of(context).size.width * 0.47,
              color: const Color(0xffffc629),
            ),
          ),

          // Copyright
          Positioned(
            left: 80,
            top: 14,
            child: Text(
              "Copyright © 2026 Mehnatse Academy All Rights Reserved",
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black,
              ),
            ),
          ),

          // Right links
          Positioned(
            right: 80,
            top: 13,
            child: Row(
              children: [
                const Text(
                  "Terms of service",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(width: 25),
                const Text(
                  "–",
                  style: TextStyle(color: Colors.white),
                ),
                const SizedBox(width: 25),
                const Text(
                  "Privacy policy",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
class _DiagonalClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(0, 0);
    path.lineTo(size.width, 0);

    // Diagonal edge
    path.lineTo(size.width - 30, size.height);
    path.lineTo(0, size.height);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}