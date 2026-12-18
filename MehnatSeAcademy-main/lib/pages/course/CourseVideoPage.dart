import 'package:flutter/material.dart';
import 'package:mehnatse_product/models/course/CourseDetails.dart';
import 'package:mehnatse_product/pages/course/VideoPlayerPage.dart';

class CourseVideoPage extends StatefulWidget {
  final String courseTitle;
  final List<CourseSection> sections;
  final Lecture? selectedLecture;

  const CourseVideoPage({
    super.key,
    required this.courseTitle,
    required this.sections,
    this.selectedLecture,
  });

  @override
  State<CourseVideoPage> createState() => _CourseVideoPageState();
}

class _CourseVideoPageState extends State<CourseVideoPage> {
  Lecture? currentLecture;

  @override
  void initState() {
    super.initState();

    currentLecture = widget.selectedLecture;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.courseTitle),
      ),

      body: Row(
        children: [
          // LEFT SIDE - SECTIONS
          SizedBox(
            width: 350,
            child: _buildLectureList(),
          ),

          // RIGHT SIDE - VIDEO
          Expanded(
            child: _buildVideoArea(),
          ),
        ],
      ),
    );
  }

  Widget _buildLectureList() {
    return Container(
      color: Colors.grey.shade100,

      child: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: widget.sections.length,

        itemBuilder: (context, sectionIndex) {
          final section = widget.sections[sectionIndex];

          return Card(
            child: ExpansionTile(
              initiallyExpanded: true,

              title: Text(
                section.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              subtitle: Text(
                '${section.lectures.length} Lectures',
              ),

              children: [
                if (section.lectures.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(15),
                    child: Text(
                      'No lectures available',
                    ),
                  )
                else
                  ...section.lectures.map(
                        (lecture) {
                      final isSelected =
                          currentLecture?.id == lecture.id;

                      return ListTile(
                        selected: isSelected,

                        leading: Icon(
                          lecture.completed!
                              ? Icons.check_circle
                              : Icons.play_circle_outline,
                          color: lecture.completed!
                              ? Colors.green
                              : Colors.blue,
                        ),

                        title: Text(
                          lecture.title!,
                        ),

                        subtitle: Text(
                          _formatDuration(
                            lecture.duration!,
                          ),
                        ),

                        onTap: () {
                          if (lecture.videoUrl == null ||
                              lecture.videoUrl!.isEmpty) {
                            return;
                          }

                          setState(() {
                            currentLecture = lecture;
                          });
                        },
                      );
                    },
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildVideoArea() {
    final lecture = currentLecture;

    if (lecture == null) {
      return const Center(
        child: Text(
          'Select a lecture to start watching',
          style: TextStyle(
            fontSize: 18,
          ),
        ),
      );
    }

    if (lecture.videoUrl == null ||
        lecture.videoUrl!.isEmpty) {
      return const Center(
        child: Text(
          'Video not available',
        ),
      );
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            lecture.title!,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton.icon(
            icon: const Icon(Icons.play_arrow),
            label: const Text('Play Video'),

            onPressed: () {

            },
          ),
        ],
      ),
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