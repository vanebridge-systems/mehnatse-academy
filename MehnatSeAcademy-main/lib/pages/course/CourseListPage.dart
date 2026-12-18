import 'package:flutter/material.dart';
import 'package:mehnatse_product/core/TopBar.dart';
import 'package:mehnatse_product/pages/course/CourseListScreen.dart';
class Courselistpage extends StatefulWidget {
  const Courselistpage({super.key});

  @override
  State<Courselistpage> createState() => _CourselistpageState();
}

class _CourselistpageState extends State<Courselistpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
          child: Column(
            children: [
              TopBar(),
              CoursePage(),
            ],
          )
      ),
    );
  }
}
