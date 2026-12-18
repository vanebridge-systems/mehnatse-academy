import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mehnatse_product/newdesign/app_controller.dart';
import 'package:mehnatse_product/newdesign/controller/mahnetcontroller.dart';
class CourseInsidePage extends GetResponsiveView<MehnatController> {
   CourseInsidePage({super.key});

  @override
  Widget? builder() {
    if (screen.isDesktop || screen.isTablet) {
      return _buildWideCourseInside();
    }
    return _buildMobileCourseInside();
  }

  Widget _buildMobileCourseInside() {
    return Obx(() {
      final course = controller.selectedCourse.value ?? controller.courses.first;
      return Scaffold(
        appBar: AppBar(title: Text(course.title)),
        body: Column(
          children: [
            _buildTabBar(),
            Expanded(child: _buildTabContent(course)),
          ],
        ),
      );
    });
  }

  Widget _buildWideCourseInside() {
    return Obx(() {
      final course = controller.selectedCourse.value ?? controller.courses.first;
      return Scaffold(
        appBar: AppBar(title: Text(course.title)),
        body: Row(
          children: [
            SizedBox(
              width: 240,
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  _railTab(0, Icons.live_tv, 'Live Classes'),
                  _railTab(1, Icons.play_circle_fill, 'Recorded Videos'),
                  _railTab(2, Icons.picture_as_pdf, 'PDF Notes'),
                ],
              ),
            ),
            const VerticalDivider(width: 1),
            Expanded(child: _buildTabContent(course)),
          ],
        ),
      );
    });
  }

  Widget _railTab(int index, IconData icon, String label) {
    return ListTile(
      selected: controller.courseTabIndex.value == index,
      leading: Icon(icon),
      title: Text(label),
      onTap: () => controller.courseTabIndex.value = index,
    );
  }

  Widget _buildTabBar() {
    return SegmentedButton<int>(
      segments: const [
        ButtonSegment(value: 0, label: Text('Classes')),
        ButtonSegment(value: 1, label: Text('Videos')),
        ButtonSegment(value: 2, label: Text('PDFs')),
      ],
      selected: {controller.courseTabIndex.value},
      onSelectionChanged: (set) => controller.courseTabIndex.value = set.first,
    );
  }

  Widget _buildTabContent(CourseModel course) {
    final tab = controller.courseTabIndex.value;
    if (tab == 0) {
      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: course.liveClasses.length,
        itemBuilder: (context, i) => Card(
          child: ListTile(
            leading: const Icon(Icons.video_camera_front),
            title: Text(course.liveClasses[i]),
            trailing: FilledButton(
              onPressed: () => Get.snackbar('LiveKit Session', 'Joining class room...'),
              child: const Text('Join'),
            ),
          ),
        ),
      );
    }
    if (tab == 1) {
      return Column(
        children: [
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('NOW PLAYING', style: TextStyle(color: Colors.tealAccent, fontSize: 12)),
                const SizedBox(height: 6),
                Text(controller.activeVideoTitle.value, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Text('Speed: ${controller.playbackSpeed.value}x'),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: course.videos.length,
              itemBuilder: (context, i) {
                final video = course.videos[i];
                return ListTile(
                  leading: const Icon(Icons.play_arrow),
                  title: Text(video),
                  onTap: () => controller.activeVideoTitle.value = video,
                );
              },
            ),
          ),
        ],
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: course.pdfs.length,
      itemBuilder: (context, i) {
        final pdf = course.pdfs[i];
        return Card(
          child: ListTile(
            leading: const Icon(Icons.picture_as_pdf, color: Colors.redAccent),
            title: Text(pdf),
            trailing: OutlinedButton(
              onPressed: () => Get.snackbar('PDF Notes', 'Opening $pdf'),
              child: const Text('Open PDF'),
            ),
          ),
        );
      },
    );
  }
}