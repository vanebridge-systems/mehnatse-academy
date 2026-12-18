import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mehnatse_product/checkoutpage.dart';

import 'package:mehnatse_product/controller/CourseControllerl.dart';
import 'package:mehnatse_product/network/ApiConfig.dart';
import 'package:mehnatse_product/pages/RgisterPage.dart';
import 'package:mehnatse_product/repositories/CourseRepository.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/course/Course.dart';



class CoursePage extends StatefulWidget {
  const CoursePage({super.key});

  @override
  State<CoursePage> createState() => _CoursePageState();
}

class _CoursePageState extends State<CoursePage>  {
  final CourseController controller = Get.put(
    CourseController(
      repository: CourseRepository(),
    ),
  );


  @override
  void initState() {
    super.initState();
    controller.getCourses();

  }


  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.errorMessage.value.isNotEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              controller.errorMessage.value,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.red,
                fontSize: 16,
              ),
            ),
          ),
        );
      }

      if (controller.courses.isEmpty) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(40),
            child: Text(
              "No courses found",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      }

      return LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          // ==========================================
          // RESPONSIVE GRID
          // ==========================================

          int crossAxisCount;

          if (width < 600) {
            // Mobile
            crossAxisCount = 1;
          } else if (width < 900) {
            // Tablet
            crossAxisCount = 2;
          } else if (width < 1300) {
            // Desktop
            crossAxisCount = 3;
          } else {
            // Large Desktop
            crossAxisCount = 4;
          }

          // ==========================================
          // RESPONSIVE SPACING
          // ==========================================

          final horizontalPadding = width < 600
              ? 16.0
              : width < 900
              ? 24.0
              : 32.0;

          final spacing = width < 600 ? 16.0 : 24.0;

          return GridView.builder(
            shrinkWrap: true,

            physics: const NeverScrollableScrollPhysics(),

            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 20,
            ),

            gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,

              crossAxisSpacing: spacing,
              mainAxisSpacing: spacing,

              // Card width ke according height
              childAspectRatio:
              width < 600
                  ? 0.82
                  : width < 900
                  ? 0.76
                  : width < 1300
                  ? 0.72
                  : 0.70,
            ),

            itemCount: controller.courses.length,

            itemBuilder: (context, index) {
              final course = controller.courses[index];

              return CourseCard(
                course: course,
              );
            },
          );
        },
      );
    });
  }
}



class CourseCard extends StatefulWidget {
  final dynamic course;

  const CourseCard({
    super.key,
    required this.course,
  });

  @override
  State<CourseCard> createState() => _CourseCardState();
}

class _CourseCardState extends State<CourseCard> with SingleTickerProviderStateMixin{
  bool isBookmarked = false;

  late AnimationController _bookmarkController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();

    _bookmarkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 1.0, end: 1.35),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 1.35, end: 1.0),
        weight: 50,
      ),
    ]).animate(
      CurvedAnimation(
        parent: _bookmarkController,
        curve: Curves.easeOut,
      ),
    );

    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 0.15,
    ).animate(
      CurvedAnimation(
        parent: _bookmarkController,
        curve: Curves.easeOutBack,
      ),
    );
  }

  @override
  void dispose() {
    _bookmarkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final course = widget.course;

    final String imageUrl = "${ApiConfig.baseUrl}/${course.image}";
    /* diagnostic logging removed for security */

    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = constraints.maxWidth;

        // ==========================================
        // RESPONSIVE VALUES
        // ==========================================

        final bool isMobile = cardWidth < 500;

        final double cardPadding =
        isMobile ? 14 : 18;

        final double titleSize =
        isMobile ? 18 : 20;

        final double priceSize =
        isMobile ? 17 : 19;

        final double instructorSize =
        isMobile ? 13 : 15;

        final double avatarSize =
        isMobile ? 34 : 40;

        final double buttonHeight =
        isMobile ? 46 : 50;

        final double badgeFontSize =
        isMobile ? 12 : 14;

        final double badgeHorizontal =
        isMobile ? 12 : 16;

        return Container(
          decoration: BoxDecoration(
            color: Colors.white,

            borderRadius:
            BorderRadius.circular(18),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 15,
                offset: const Offset(0, 6),
              ),
            ],
          ),

          child: ClipRRect(
            borderRadius:
            BorderRadius.circular(18),

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                // ==========================================
                // IMAGE
                // ==========================================

                Stack(
                  children: [

                    AspectRatio(
                      aspectRatio: 1.65,

                      child: Image.network(
                        imageUrl,

                        width: double.infinity,

                        fit: BoxFit.cover,

                        errorBuilder:
                            (context, error, stackTrace) {
                          return Container(
                            color:
                            Colors.grey.shade200,

                            child: const Center(
                              child: Icon(
                                Icons
                                    .image_not_supported_outlined,
                                size: 40,
                                color: Colors.grey,
                              ),
                            ),
                          );
                        },
                      ),
                    ),


                    // ========================================
                    // CATEGORY
                    // ========================================

                    Positioned(
                      left: isMobile ? 12 : 16,
                      top: isMobile ? 12 : 16,

                      child: Container(
                        padding:
                        EdgeInsets.symmetric(
                          horizontal:
                          badgeHorizontal,
                          vertical:
                          isMobile ? 7 : 8,
                        ),

                        decoration:
                        BoxDecoration(
                          color:
                          const Color(0xFF5548E5),

                          borderRadius:
                          BorderRadius.circular(6),
                        ),

                        child: Text(
                          course.category,

                          maxLines: 1,

                          overflow:
                          TextOverflow.ellipsis,

                          style: TextStyle(
                            color: Colors.white,
                            fontSize:
                            badgeFontSize,
                            fontWeight:
                            FontWeight.w600,
                          ),
                        ),
                      ),
                    ),



                 /*   Positioned(
                      right: isMobile ? 12 : 16,
                      top: isMobile ? 12 : 16,

                      child: InkWell(
                        onTap: () {
                          // setState(() {
                          //   isBookmarked = !isBookmarked;
                          // });
                        },

                        borderRadius:
                        BorderRadius.circular(50),

                        child: Container(
                          width:
                          isMobile ? 36 : 40,
                          height:
                          isMobile ? 36 : 40,

                          decoration:
                          const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),

                          child: Icon(
                            isBookmarked
                                ? Icons.bookmark
                                : Icons.bookmark_border,

                            color:
                            const Color(0xFF555555),

                            size:
                            isMobile ? 20 : 22,
                          ),
                        ),
                      ),
                    ),*/
                    Positioned(
                      right: isMobile ? 12 : 16,
                      top: isMobile ? 12 : 16,
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              isBookmarked = !isBookmarked;
                            });

                            if (isBookmarked) {
                              _bookmarkController.forward(from: 0);
                            } else {
                              _bookmarkController.reverse();
                            }
                          },
                          borderRadius: BorderRadius.circular(50),
                          child: Container(
                            width: isMobile ? 36 : 40,
                            height: isMobile ? 36 : 40,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: AnimatedBuilder(
                              animation: _bookmarkController,
                              builder: (context, child) {
                                return Transform.rotate(
                                  angle: _rotationAnimation.value,
                                  child: Transform.scale(
                                    scale: _scaleAnimation.value,
                                    child: Icon(
                                      isBookmarked
                                          ? Icons.bookmark
                                          : Icons.bookmark_border,

                                      color: isBookmarked
                                          ? const Color(0xFF5548E5)
                                          : const Color(0xFF555555),

                                      size: isMobile ? 20 : 22,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                // ==========================================
                // CONTENT
                // ==========================================

                Expanded(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      cardPadding,
                      16,
                      cardPadding,
                      cardPadding,
                    ),

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        // ======================================
                        // INSTRUCTOR + PRICE
                        // ======================================

                        Row(
                          children: [

                            Container(
                              width: avatarSize,
                              height: avatarSize,

                              decoration:
                              const BoxDecoration(
                                shape: BoxShape.circle,
                              ),

                              child: ClipOval(
                                child: Image.network(imageUrl,

                                  fit: BoxFit.cover,

                                  errorBuilder:
                                      (context,
                                      error,
                                      stackTrace) {
                                    return Container(
                                      color: Colors
                                          .grey
                                          .shade300,

                                      child:
                                      Icon(
                                        Icons.person,
                                        color:
                                        Colors.grey,
                                        size:
                                        isMobile
                                            ? 20
                                            : 24,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),

                            SizedBox(
                              width:
                              isMobile ? 8 : 10,
                            ),

                            Expanded(
                              child: Text(
                                course.teacherName ??
                                    "Instructor",

                                maxLines: 1,

                                overflow:
                                TextOverflow.ellipsis,

                                style: TextStyle(
                                  fontSize:
                                  instructorSize,
                                  color:
                                  const Color(
                                    0xFF777777,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(width: 5),

                            Flexible(
                              child: Text(
                                "₹${course.price.toStringAsFixed(2)}",

                                maxLines: 1,

                                overflow:
                                TextOverflow.ellipsis,

                                style: TextStyle(
                                  color:
                                  const Color(
                                    0xFF5548E5,
                                  ),
                                  fontSize:
                                  priceSize,
                                  fontWeight:
                                  FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 14),

                        // ======================================
                        // TITLE
                        // ======================================

                        Text(
                          course.title,

                          maxLines: 2,

                          overflow:
                          TextOverflow.ellipsis,

                          style: TextStyle(
                            fontSize: titleSize,

                            fontWeight:
                            FontWeight.w600,

                            color:
                            const Color(0xFF252936),

                            height: 1.25,
                          ),
                        ),

                        const SizedBox(height: 12),

                        // ======================================
                        // RATING
                        // ======================================

                        Row(
                          children: [

                            ...List.generate(
                              5,
                                  (index) {
                                return Icon(
                                  Icons.star,
                                  size:
                                  isMobile
                                      ? 16
                                      : 18,
                                  color:
                                  const Color(
                                    0xFFFFC126,
                                  ),
                                );
                              },
                            ),

                            const SizedBox(width: 5),

                            Text(
                              "(4.7/5)",

                              style: TextStyle(
                                fontSize:
                                isMobile
                                    ? 12
                                    : 13,
                                color:
                                const Color(
                                  0xFF777777,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 14),

                        const Divider(
                          height: 1,
                          color:
                          Color(0xFFD9D9D9),
                        ),

                        const Spacer(),

                        // ======================================
                        // ENROLL BUTTON
                        // ======================================

                        SizedBox(
                          width: double.infinity,

                          height: buttonHeight,

                          child: ElevatedButton(
                            onPressed: () => onEnrollClick(widget.course),

                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                              const Color(
                                0xFF5548E5,
                              ),

                              foregroundColor:
                              Colors.white,

                              elevation: 0,

                              padding: EdgeInsets.zero,

                              shape: RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius
                                    .circular(8),
                              ),
                            ),

                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,

                              children: [

                                Text(
                                  "Enroll Now",

                                  style: TextStyle(
                                    fontSize: isMobile ? 13 : 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),

                                const SizedBox(
                                  width: 7,
                                ),

                                Icon(
                                  Icons.arrow_forward,
                                  size: isMobile
                                      ? 17
                                      : 19,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  Future<void> onEnrollClick(Course course) async {
    final prefs = await SharedPreferences.getInstance();

    final token = prefs.getString('token');

    if (token == null || token.isEmpty) {
      // User login nahi hai
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const RegistrationPage(),
        ),
      );
      return;
    }
    else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CheckoutPage(
            product:course,
          ),
        ),
      );

    }

    // User login hai

  }
}

