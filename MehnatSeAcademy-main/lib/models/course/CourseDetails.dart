class CourseDetailsResponse {
  final bool success;
  CourseDetails course;

  CourseDetailsResponse({
    required this.success,
    required this.course,
  });

  factory CourseDetailsResponse.fromJson(Map<String, dynamic> json) {
    return CourseDetailsResponse(
      success: json['success'] ?? false,
      course: CourseDetails.fromJson(json['course'] ?? {}),
    );
  }
}

class CourseDetails {
  final int id;
  final String title;
  final String? description;
  final String? thumbnail;
  final double price;
  final bool enrolled;
  final bool expired;

  final List<CourseSection> sections;

  CourseDetails({
    required this.id,
    required this.title,
    this.description,
    this.thumbnail,
    required this.price,
    required this.enrolled,
    required this.expired,
    required this.sections,
  });

  factory CourseDetails.fromJson(Map<String, dynamic> json) {
    return CourseDetails(
      id: int.tryParse(json['id'].toString()) ?? 0,
      title: json['title'] ?? '',
      description: json['description'],
      thumbnail: json['thumbnail'],
      price: double.tryParse(json['price'].toString()) ?? 0,
      enrolled: json['enrolled'] ?? false,
      expired: json['expired'] ?? false,
      sections: (json['sections'] as List? ?? [])
          .map((e) => CourseSection.fromJson(e))
          .toList(),
    );
  }
}

class CourseSection {
  final int id;
  final String title;
  final List<Lecture> lectures;

  CourseSection({
    required this.id,
    required this.title,
    required this.lectures,
  });

  factory CourseSection.fromJson(Map<String, dynamic> json) {
    return CourseSection(
      id: int.tryParse(json['id'].toString()) ?? 0,
      title: json['title'] ?? '',
      lectures: (json['lectures'] as List? ?? [])
          .map((e) => Lecture.fromJson(e))
          .toList(),
    );
  }
}

class Lecture {
  int? id;
  String? title;
  String? videoUrl;
  int? recordingId;
  String? egressId;
  String? roomName;
  Null? recordingUrl;
  String? hlsLiveUrl;
  String? hlsArchiveUrl;
  String? recordingStatus;
  int? duration;
  bool? completed;
  int? watchedSeconds;

  Lecture(
      {this.id,
        this.title,
        this.videoUrl,
        this.recordingId,
        this.egressId,
        this.roomName,
        this.recordingUrl,
        this.hlsLiveUrl,
        this.hlsArchiveUrl,
        this.recordingStatus,
        this.duration,
        this.completed,
        this.watchedSeconds});

  Lecture.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    videoUrl = json['video_url'];
    recordingId = json['recording_id'];
    egressId = json['egress_id'];
    roomName = json['room_name'];
    recordingUrl = json['recording_url'];
    hlsLiveUrl = json['hls_live_url'];
    hlsArchiveUrl = json['hls_archive_url'];
    recordingStatus = json['recording_status'];
    duration = json['duration'];
    completed = json['completed'];
    watchedSeconds = json['watched_seconds'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['video_url'] = this.videoUrl;
    data['recording_id'] = this.recordingId;
    data['egress_id'] = this.egressId;
    data['room_name'] = this.roomName;
    data['recording_url'] = this.recordingUrl;
    data['hls_live_url'] = this.hlsLiveUrl;
    data['hls_archive_url'] = this.hlsArchiveUrl;
    data['recording_status'] = this.recordingStatus;
    data['duration'] = this.duration;
    data['completed'] = this.completed;
    data['watched_seconds'] = this.watchedSeconds;
    return data;
  }
}