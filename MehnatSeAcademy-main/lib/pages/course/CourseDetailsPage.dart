import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mehnatse_product/controller/CourseControllerl.dart';
import 'package:mehnatse_product/core/TopBar.dart';
import 'package:mehnatse_product/models/course/CourseDetails.dart';
import 'package:mehnatse_product/pages/course/VideoPlayerPage.dart';
import 'package:mehnatse_product/repositories/CourseRepository.dart';

class CourseDetailsPage extends StatefulWidget {

  final int courseId;
  final int userId;

  const CourseDetailsPage({
    super.key,
    required this.courseId,
    required this.userId,
  });

  @override
  State<CourseDetailsPage> createState() => _CourseDetailsPageState();
}

class _CourseDetailsPageState extends State<CourseDetailsPage> {

  late CourseController viewModel;

  @override
  void initState() {

    super.initState();

    viewModel = Get.put(
      CourseController(
        repository: CourseRepository(),
      ),
    );

    viewModel.getCourseDetails(
      courseId: widget.courseId,
      userId: widget.userId,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            TopBar(),
            Obx(() {
              if (viewModel.isLoadingDetials.value) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (viewModel.errordetailMessage.value.isNotEmpty) {

                return Center(
                  child: Text(
                    viewModel.errordetailMessage.value,
                  ),
                );
              }

              CourseDetailsResponse? course = viewModel.courseDetails.value;

              if (course == null) {

                return const Center(
                  child: Text('Course not found'),
                );
              }

              return _buildCourse(course);
            }),
          ],
        ),
      ),
    );
  }




  Widget _buildCourse(CourseDetailsResponse data) {
    final course = data.course;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 700;

        return Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 16 : 60,
            vertical: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Breadcrumb
              const Text(
                'My Courses  >  Details',
                style: TextStyle(
                  color: Colors.blueGrey,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 20),

              // HEADER
              if (isMobile)
                _mobileHeader(course)
              else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _courseInfo(course),
                    ),
                    const SizedBox(width: 30),
                    _courseCard(course),
                  ],
                ),

              if (isMobile) ...[
                const SizedBox(height: 20),
                _courseCard(course),
              ],

              const SizedBox(height: 25),

              // TABS
              Container(
                decoration: BoxDecoration(
                  color: Colors.blueGrey.withOpacity(.05),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    _TabItem(title: 'Description', active: true),
                    _TabItem(title: 'Video'),
                    _TabItem(title: 'Test'),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // COURSE CONTENT
              const Text(
                'Course Content',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              _buildSections(data),
            ],
          ),
        );
      },
    );
  }


  Widget _courseInfo(CourseDetails course) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          course.title,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            const Icon(
              Icons.calendar_today_outlined,
              size: 17,
              color: Colors.grey,
            ),
            const SizedBox(width: 7),
            Text(
              'Validity: ${course.expired ?? 365} Days',
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),
          ],
        ),

        const SizedBox(height: 18),

        if (course.description != null)
          Text(
            course.description.toString(),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.black87,
              height: 1.5,
            ),
          ),
      ],
    );
  }
  Widget _mobileHeader(CourseDetails course) {
    return _courseInfo(course);
  }
  Widget _courseCard(CourseDetails course) {
    return Container(
      width: MediaQuery.sizeOf(context).width < 700
          ? (MediaQuery.sizeOf(context).width - 32).clamp(240.0, 420.0).toDouble()
          : 315.0,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.12),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Course Image
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: course.thumbnail != null &&
                course.thumbnail.toString().isNotEmpty
                ? Image.network(
              course!.thumbnail!,
              width: double.infinity,
              height: 165,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) {
                return _imagePlaceholder();
              },
            )
                : _imagePlaceholder(),
          ),

          const SizedBox(height: 12),

          Text(
            course.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              const Icon(
                Icons.calendar_today_outlined,
                size: 14,
                color: Colors.grey,
              ),
              const SizedBox(width: 5),
              Text(
                'Validity: ${course.expired ?? 365} Days',
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: course.enrolled
                  ? null
                  : () {
                // Buy Course
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[800],
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  vertical: 13,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7),
                ),
              ),
              child: Text(
                course.enrolled ? 'Purchased' : 'Buy Course',
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget _imagePlaceholder() {
    return Container(
      height: 165,
      width: double.infinity,
      color: Colors.grey.shade200,
      child: const Icon(
        Icons.school,
        size: 55,
        color: Colors.grey,
      ),
    );
  }
  Widget _buildSections(CourseDetailsResponse data) {
    final sections = data.course.sections;

    if (sections.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(30),
          child: Text('No course content available'),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: sections.length,
      itemBuilder: (context, index) {

        final section = sections[index];

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.07),
                blurRadius: 8,
              ),
            ],
          ),
          child: ExpansionTile(

            leading: CircleAvatar(
              backgroundColor: Colors.blue.shade50,
              child: const Icon(
                Icons.folder_outlined,
                color: Colors.blue,
              ),
            ),

            title: Text(
              section.title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            subtitle: Text(
              '${section.lectures.length} Lectures',
            ),

            children: section.lectures
                .map((lecture) => _lectureTile(lecture))
                .toList(),

          ),
        );
      },
    );
  }

  // Widget _lectureTile(Lecture lecture) {
  //   final bool hasVideo =
  //       lecture.videoUrl != null &&
  //           lecture.videoUrl.toString().isNotEmpty;
  //
  //   return ListTile(
  //     leading: CircleAvatar(
  //       child: Icon(
  //         lecture.completed!
  //             ? Icons.check
  //             : hasVideo
  //             ? Icons.play_arrow
  //             : Icons.lock,
  //       ),
  //     ),
  //
  //     title: Text(
  //       lecture.title!,
  //     ),
  //
  //     subtitle: Text(
  //       _formatDuration(lecture.duration!),
  //     ),
  //
  //     trailing: lecture.completed!
  //         ? const Icon(
  //       Icons.check_circle,
  //       color: Colors.green,
  //     )
  //         : hasVideo
  //         ? const Icon(
  //       Icons.play_circle_outline,
  //     )
  //         : const Icon(
  //       Icons.lock_outline,
  //       color: Colors.grey,
  //     ),
  //
  //     onTap: !hasVideo
  //         ? null
  //         : () {
  //
  //       Navigator.push(
  //         context,
  //         MaterialPageRoute(
  //           builder: (_) => StudentCourseVideoPage(
  //             title: lecture.title!,
  //             videoUrl: lecture.hlsLiveUrl.toString(),
  //             lectureId: 1,
  //           )
  //         ),
  //       );
  //
  //     },
  //   );
  // }

  Widget _lectureTile(Lecture lecture) {
    final liveUrl = lecture.hlsLiveUrl?.toString() ?? '';
    final archiveUrl = lecture.hlsArchiveUrl?.toString() ?? '';

    final status = lecture.recordingStatus?.toString() ?? '';

    final isRecording = status.toLowerCase() == 'recording';

    final hasVideo =
        liveUrl.startsWith('http') ||
            archiveUrl.startsWith('http') ||
            (lecture.videoUrl?.startsWith('http') ?? false);

    final selectedUrl = isRecording
        ? (liveUrl.startsWith('http') ? liveUrl : archiveUrl)
        : (archiveUrl.startsWith('http')
        ? archiveUrl
        : lecture.videoUrl ?? '');

    return ListTile(
      leading: CircleAvatar(
        child: Icon(
          lecture.completed == true
              ? Icons.check
              : hasVideo
              ? Icons.play_arrow
              : Icons.lock,
        ),
      ),
      title: Text(lecture.title ?? ''),
      subtitle: Text(
        isRecording
            ? 'LIVE CLASS • ${_formatDuration(lecture.duration ?? 0)}'
            : _formatDuration(lecture.duration ?? 0),
      ),
      trailing: isRecording
          ? const Icon(Icons.circle, color: Colors.red, size: 13)
          : hasVideo
          ? const Icon(Icons.play_circle_outline)
          : const Icon(Icons.lock_outline),
      onTap: !hasVideo || selectedUrl.isEmpty
          ? null
          : () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => StudentCourseVideoPage(
              lectureId: lecture.id!,
              title: lecture.title ?? 'Lecture',
              videoUrl: selectedUrl,
              liveUrl: liveUrl,
              archiveUrl: archiveUrl,
              isLive: isRecording,
            ),
          ),
        );
      },
    );
  }


  String _formatDuration(int seconds) {

    final duration = Duration(
      seconds: seconds,
    );

    final hours = duration.inHours;
    final minutes =
    duration.inMinutes.remainder(60);
    final secs =
    duration.inSeconds.remainder(60);

    if (hours > 0) {

      return '$hours:${minutes.toString().padLeft(2, '0')}:'
          '${secs.toString().padLeft(2, '0')}';

    }

    return '$minutes:${secs.toString().padLeft(2, '0')}';
  }

}
class _TabItem extends StatelessWidget {
  final String title;
  final bool active;

  const _TabItem({
    required this.title,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        border: active
            ? const Border(
          bottom: BorderSide(
            color: Colors.blue,
            width: 3,
          ),
        )
            : null,
      ),
      child: Text(
        title,
        style: TextStyle(
          color: active ? Colors.blue : Colors.black87,
          fontWeight:
          active ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}