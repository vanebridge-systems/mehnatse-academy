
class CourseModel {
  final String id;
  final String title;
  final String instructor;
  final String badge;
  final double rating;
  final int price;
  final int originalPrice;
  final List<String> videos;
  final List<String> pdfs;
  final List<String> liveClasses;

  const CourseModel({
    required this.id,
    required this.title,
    required this.instructor,
    required this.badge,
    required this.rating,
    required this.price,
    required this.originalPrice,
    required this.videos,
    required this.pdfs,
    required this.liveClasses,
  });
}

