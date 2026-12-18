import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mehnatse_product/pages/HomePage.dart';
import 'package:mehnatse_product/pages/course/CourseDetailsPage.dart';
import 'package:mehnatse_product/pages/course/CourseListPage.dart';
import 'package:mehnatse_product/pages/course/CourseListScreen.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:mehnatse_product/core/AppColors.dart';
import 'package:mehnatse_product/core/ContantStrngs.dart';
import 'package:mehnatse_product/core/widget/app_logo.dart';
import 'package:mehnatse_product/pages/RgisterPage.dart';

import '../pages/userpurchase_dashborad/my_brached.dart' show MyCoursesPage;

class ResponsiveNavbar extends StatefulWidget {
  const ResponsiveNavbar({super.key});

  @override
  State<ResponsiveNavbar> createState() => _ResponsiveNavbarState();
}

class _ResponsiveNavbarState extends State<ResponsiveNavbar> {
  String? token;
  String userName = '';

  @override
  void initState() {
    super.initState();
    _loadUser();
  }
  Future<void> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();

    final savedToken = prefs.getString("token");
    final savedName = prefs.getString("user_name");

    if (!mounted) return;

    setState(() {
      token = savedToken;
      userName = savedName ?? '';
    });
  }



  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove("token");
    await prefs.remove("user_id");
    await prefs.remove("user_name");
    await prefs.remove("user_email");
    await prefs.remove("user_mobile");

    if (!mounted) return;

    setState(() {
      token = null;
      userName = '';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Logout successful"),
      ),
    );
  }



  bool get isLoggedIn {
    return token != null && token!.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    // Desktop
    if (width >= 1000) {
      return _desktopNavbar(context);
    }

    // Tablet + Mobile
    return _mobileNavbar(context);
  }



  Widget _desktopNavbar(BuildContext context) {
    return Container(
      height: 88,
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
      ),
      child: Row(
        children: [
          // Logo
          const AppLogo(
            width: 200,
          ),

          const Spacer(),

          _navItem('Home'),

          _navItem(
            'Courses',
            dropdown: true,
          ),

          _navItem(
            'Services',
            dropdown: true,
          ),
          _navItem('My Course'),

          _navItem('Blog'),

          const SizedBox(width: 15),

          // Register / Profile
          isLoggedIn
              ? _profileButton(context)
              : _contactButton(context),
        ],
      ),
    );
  }

  Widget _mobileNavbar(BuildContext context) {
    return Container(
      height: 70,
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
      ),
      child: Row(
        children: [
          // Logo
          const Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: AppLogo(
                width: 125,
              ),
            ),
          ),

          // Profile
          if (isLoggedIn)
            _mobileProfileButton(context),

          // Menu
          Builder(
            builder: (context) {
              return IconButton(
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
                icon: const Icon(
                  Icons.menu,
                  size: 30,
                  color: AppColors.dark,
                ),
              );
            },
          ),
        ],
      ),
    );
  }



  // Widget _navItem(
  //     String title, {
  //       bool dropdown = false,
  //     }) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(
  //       horizontal: 12,
  //     ),
  //     child: InkWell(
  //       onTap: () async{
  //         final prefs = await SharedPreferences.getInstance();
  //         final userid = prefs.getString("user_id");
  //
  //         if(userid!=null && userid!=" ") {
  //           Navigator.push(
  //             context,
  //             MaterialPageRoute(
  //               builder: (_) =>
  //                   CourseDetailsPage(
  //                     courseId: 1,
  //                     userId: int.parse(userid!),
  //                   ),
  //             ),
  //           );
  //         }
  //         else
  //           {
  //             Get.snackbar(
  //               "Login or Register",
  //               "Please login or registration",
  //             );
  //
  //           }
  //
  //       },
  //       child: Row(
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           Text(
  //             title,
  //             style: const TextStyle(
  //               fontSize: 15,
  //               fontWeight: FontWeight.w500,
  //               color: AppColors.dark,
  //             ),
  //           ),
  //
  //           if (dropdown) ...[
  //             const SizedBox(width: 3),
  //
  //             const Icon(
  //               Icons.keyboard_arrow_down,
  //               size: 17,
  //             ),
  //           ],
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget _navItem(
      String title, {
        bool dropdown = false,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
      ),
      child: InkWell(
        onTap: () {
          if (title == 'Home') {
            // Home Page
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const HomePage(),
              ),
            );
          }

          else if (title == 'Courses') {
            // Course Page
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const Courselistpage(),
              ),
            );
          }

          else if (title == 'Services') {
            // Services Page
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //     builder: (_) => const TeacherLiveClassPage(
            //       title: 'Physics Live Class',
            //       roomName: 'physics_live_1',
            //     ),
            //   ),
            // );
          }

          else if (title == 'My Course') {
            // My Course ke liye login check
            _openMyCourse();
          }

          else if (title == 'Blog') {
            // Blog Page
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //     builder: (_) => const BlogPage(),
            //   ),
            // );
          }
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: AppColors.dark,
              ),
            ),

            if (dropdown) ...[
              const SizedBox(width: 3),
              const Icon(
                Icons.keyboard_arrow_down,
                size: 17,
              ),
            ],
          ],
        ),
      ),
    );
  }


  Widget _profileButton(BuildContext context) {
    return PopupMenuButton<String>(
      offset: const Offset(0, 55),

      onSelected: (value) async {
        if (value == 'profile') {
          // TODO:

        }

        if (value == 'logout') {
          await _logout();
        }
      },

      itemBuilder: (context) {
        return const [
          PopupMenuItem<String>(
            value: 'profile',
            child: Row(
              children: [
                Icon(
                  Icons.person_outline,
                  size: 20,
                ),
                SizedBox(width: 10),
                Text("Profile"),
              ],
            ),
          ),

          PopupMenuItem<String>(
            value: 'logout',
            child: Row(
              children: [
                Icon(
                  Icons.logout,
                  size: 20,
                ),
                SizedBox(width: 10),
                Text("Logout"),
              ],
            ),
          ),
        ];
      },

      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: AppColors.secondary,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 19,
              backgroundColor: Colors.white,
              child: Icon(
                Icons.person,
                color: AppColors.dark,
                size: 22,
              ),
            ),

            const SizedBox(width: 8),

            Text(
              userName.isNotEmpty ? userName : "User",
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.dark,
              ),
            ),

            const SizedBox(width: 3),

            const Icon(
              Icons.keyboard_arrow_down,
              size: 18,
              color: AppColors.dark,
            ),
          ],
        ),
      ),
    );
  }



  Widget _mobileProfileButton(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: (value) async {
        if (value == 'profile') {
          // TODO:

        }

        if (value == 'logout') {
          await _logout();
        }
      },

      itemBuilder: (context) {
        return const [
          PopupMenuItem<String>(
            value: 'profile',
            child: Row(
              children: [
                Icon(Icons.person_outline),
                SizedBox(width: 10),
                Text("Profile"),
              ],
            ),
          ),

          PopupMenuItem<String>(
            value: 'logout',
            child: Row(
              children: [
                Icon(Icons.logout),
                SizedBox(width: 10),
                Text("Logout"),
              ],
            ),
          ),
        ];
      },

      child: CircleAvatar(
        radius: 20,
        backgroundColor: AppColors.secondary,
        child: const Icon(
          Icons.person,
          color: AppColors.dark,
        ),
      ),
    );
  }



  Widget _contactButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const RegistrationPage(),
          ),
        );
      },

      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.secondary,
        foregroundColor: Colors.black,
        elevation: 0,

        minimumSize: const Size(
          145,
          48,
        ),

        padding: const EdgeInsets.symmetric(
          horizontal: 16,
        ),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),

      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            Contantstrngs.register,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(width: 8),

          Icon(
            Icons.arrow_forward,
            size: 18,
          ),
        ],
      ),
    );
  }

  void _openMyCourse() async{
            final prefs = await SharedPreferences.getInstance();
            final userid = prefs.getString("user_id");

            if(userid!=null && userid!=" ") {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      MyCoursesPage(),
                ),
              );
            }
            else
              {
                Get.snackbar(
                  "Login or Register",
                  "Please login or registration",
                );

              }
  }
}
