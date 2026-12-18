import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mehnatse_product/controller/CourseControllerl.dart';
import 'package:mehnatse_product/models/course/MyCourse.dart';
import 'package:mehnatse_product/network/ApiConfig.dart';
import 'package:mehnatse_product/pages/course/CourseDetailsPage.dart';

import 'package:mehnatse_product/repositories/CourseRepository.dart';
import 'package:shared_preferences/shared_preferences.dart';



class MyCoursesPage extends StatefulWidget {
  const MyCoursesPage({super.key});

  @override
  State<MyCoursesPage> createState() => _MyCoursesPageState();
}

class _MyCoursesPageState extends State<MyCoursesPage> {



  late CourseController controller;

  @override
  void initState() {

    super.initState();

    controller = Get.put(
      CourseController(
        repository: CourseRepository(),
      ),
    );

    controller.getMyCourses();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff8f9fb),

      body: LayoutBuilder(
        builder: (context, constraints) {

          final bool isMobile =
              constraints.maxWidth < 700;

          final bool isTablet =
              constraints.maxWidth >= 700 &&
                  constraints.maxWidth < 1100;

          return Row(
            children: [

              // =====================================
              // SIDEBAR
              // =====================================

              if (!isMobile)
                SizedBox(
                  width: isTablet ? 210 : 240,
                  child: _buildSidebar(context),
                ),

              // =====================================
              // MAIN CONTENT
              // =====================================

              Expanded(
                child: Column(
                  children: [

                    _buildTopBar(
                      context,
                      isMobile,
                    ),

                    Expanded(
                      child: _buildContent(
                        context,
                        isMobile,
                        isTablet,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }



  Widget _buildTopBar(
      BuildContext context,
      bool isMobile,
      ) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Colors.grey.shade200,
          ),
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 30,
      ),
      child: Row(
        children: [

          if (isMobile)
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.menu,
              ),
            ),

          const Text(
            "MehnatSe",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xff1264a3),
            ),
          ),

          const Spacer(),

          const Icon(
            Icons.notifications_none,
            size: 25,
          ),

          const SizedBox(width: 20),

          const CircleAvatar(
            radius: 18,
            child: Icon(
              Icons.person,
              size: 20,
            ),
          ),

          if (!isMobile) ...[

            const SizedBox(width: 10),

            const Text(
              "Student",
              style: TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),

            const Icon(
              Icons.keyboard_arrow_down,
            ),
          ],
        ],
      ),
    );
  }

  // =================================================
  // SIDEBAR
  // =================================================

  Widget _buildSidebar(
      BuildContext context,
      ) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [

          const SizedBox(height: 25),

          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 25,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "STUDY MATERIAL",
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          _sidebarItem(
            icon: Icons.school_outlined,
            title: "Our Courses",
            onTap: () {},
          ),

          _sidebarItem(
            icon: Icons.notifications_none,
            title: "Notification",
            onTap: () {},
          ),

          const SizedBox(height: 20),

          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 25,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "MY STUFF",
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          _sidebarItem(
            icon: Icons.menu_book_outlined,
            title: "My Courses",
            selected: true,
            onTap: () {},
          ),

          _sidebarItem(
            icon: Icons.receipt_long_outlined,
            title: "Purchase History",
            onTap: () {},
          ),

          _sidebarItem(
            icon: Icons.person_outline,
            title: "My Profile",
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _sidebarItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool selected = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 2,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 45,
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
          ),
          decoration: BoxDecoration(
            color: selected
                ? const Color(0xffeaf4fb)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [

              Icon(
                icon,
                size: 20,
                color: selected
                    ? const Color(0xff0968a8)
                    : Colors.grey.shade700,
              ),

              const SizedBox(width: 14),

              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  color: selected
                      ? const Color(0xff0968a8)
                      : Colors.grey.shade700,
                  fontWeight: selected
                      ? FontWeight.w600
                      : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =================================================
  // CONTENT
  // =================================================

  Widget _buildContent(
      BuildContext context,
      bool isMobile,
      bool isTablet,
      ) {
    return Obx(
          () {

        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }


        if (controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Text(
              controller.errorMessage.value,
              style: const TextStyle(
                color: Colors.red,
              ),
            ),
          );
        }


        if (controller.courses.isEmpty) {
          return const Center(
            child: Text(
              "No purchased courses found",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          );
        }


        return SingleChildScrollView(
          padding: EdgeInsets.all(
            isMobile ? 16 : 30,
          ),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              // ===================================
              // TABS
              // ===================================

              Row(
                children: [

                  _tabButton(
                    title: "PAID COURSES",
                    selected: true,
                  ),

                  const SizedBox(width: 10),

                  _tabButton(
                    title: "FREE COURSES",
                    selected: false,
                  ),
                ],
              ),

              const SizedBox(height: 25),


              // ===================================
              // COURSE GRID
              // ===================================

              GridView.builder(
                shrinkWrap: true,
                physics:
                const NeverScrollableScrollPhysics(),

                gridDelegate:
                SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent:
                  isMobile ? 500 : 360,

                  mainAxisExtent:
                  isMobile ? 430 : 405,

                  crossAxisSpacing: 22,
                  mainAxisSpacing: 22,
                ),

                itemCount: controller.myCourses.length,

                itemBuilder: (
                    context,
                    index,
                    ) {

                  final course = controller.myCourses[index];

                  return _courseCard(
                    context,
                    course,
                    isMobile,
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // =================================================
  // TAB
  // =================================================

  Widget _tabButton({
    required String title,
    required bool selected,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: selected
            ? const Color(0xffeef6fb)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        boxShadow: selected
            ? [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 5,
          ),
        ]
            : null,
      ),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: selected
              ? const Color(0xff0968a8)
              : Colors.black87,
        ),
      ),
    );
  }

  // =================================================
  // COURSE CARD
  // =================================================

  Widget _courseCard(
      BuildContext context,
      PurchaseCourses course,
      bool isMobile,
      ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(10),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(10),

            child: AspectRatio(
              aspectRatio: 1.9,
              child: Image.network(
                _getImageUrl(course.image.toString()),
                fit: BoxFit.cover,

                errorBuilder: (_, __, ___) {
                  return Container(
                    color: Colors.grey.shade200,
                    child: const Icon(
                      Icons.image_not_supported,
                      size: 40,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 12),

          // TITLE
          Text(
            course.title.toString(),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,

            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 8),

          // DESCRIPTION
          Text(
            course.description.toString(),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,

            style: TextStyle(
              fontSize: 12.5,
              color: Colors.grey.shade600,
            ),
          ),

          const Spacer(),

          // STATUS
          Row(
            children: [
              Icon(
                Icons.verified,
                size: 17,
                color: Colors.green.shade600,
              ),

              const SizedBox(width: 7),

              Text(
                course.purchaseStatus.toString().toUpperCase(),
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.green.shade700,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 7),

          // REMAINING
          Row(
            children: [
              Icon(
                Icons.calendar_today,
                size: 17,
                color: course.expired!
                    ? Colors.red
                    : Colors.orange.shade600,
              ),

              const SizedBox(width: 7),

              Text(
                course.expired!
                    ? "Course Expired"
                    : "${course.remainingDays} Days Remaining",

                style: TextStyle(
                  fontSize: 12,
                  color: course.expired!
                      ? Colors.red
                      : Colors.grey.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          const Divider(),

          const SizedBox(height: 10),

          // BUTTONS
          Row(
            children: [

              Expanded(
                child: SizedBox(
                  height: 38,

                  child: ElevatedButton(
                    onPressed: course.expired!
                        ? null
                        : () async {

                      final prefs = await SharedPreferences.getInstance();
                      final userid = prefs.getString("user_id");
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              CourseDetailsPage(
                                courseId: course.id!.toInt(),
                                userId: int.parse(userid!),
                              )
                        ),
                      );


                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      const Color(0xff0566a8),

                      foregroundColor: Colors.white,

                      disabledBackgroundColor:
                      Colors.grey.shade300,

                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(6),
                      ),
                    ),

                    child: Text(
                      course.expired!
                          ? "Expired"
                          : "View Content",

                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: SizedBox(
                  height: 38,

                  child: OutlinedButton(
                    onPressed: course.expired!
                        ? null
                        : () {
                      // Extend validity
                    },

                    style: OutlinedButton.styleFrom(
                      foregroundColor:
                      const Color(0xff0566a8),

                      side: const BorderSide(
                        color: Color(0xff0566a8),
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(6),
                      ),
                    ),

                    child: const Text(
                      "Extend Validity",
                      style: TextStyle(
                        fontSize: 11.5,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  String _getImageUrl(String image) {

    if (image.isEmpty) {
      return '';
    }

    if (image.startsWith('http://') ||
        image.startsWith('https://')) {
      return image;
    }

    return '${ApiConfig.baseUrl}/$image';
  }
}