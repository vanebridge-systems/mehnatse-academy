class Course {
  final int id;
  final String category;
  final String title;
  final String shortDescription;
  final String fullDescription;
  final String teacherName;
  final double price;
  final int durationDays;
  final String image;
  final String status;
  final String? createdAt;
  final String? lastUpdated;
  final String? reviewStart;

  Course({
    required this.id,
    required this.category,
    required this.title,
    required this.shortDescription,
    required this.fullDescription,
    required this.teacherName,
    required this.price,
    required this.durationDays,
    required this.image,
    required this.status,
    this.createdAt,
    this.lastUpdated,
    this.reviewStart,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,

      category: json['category']?.toString() ?? '',

      title: json['title']?.toString() ?? '',

      shortDescription:
      json['short_description']?.toString() ?? '',

      fullDescription:
      json['full_description']?.toString() ?? '',

      teacherName:
      json['teacher_name']?.toString() ?? '',

      price: double.tryParse(
        json['price']?.toString() ?? '0',
      ) ??
          0.0,

      durationDays: int.tryParse(
        json['duration_days']?.toString() ?? '0',
      ) ??
          0,

      image: json['image']?.toString() ?? '',

      status: json['status']?.toString() ?? '',

      createdAt: json['created_at']?.toString(),

      lastUpdated: json['last_updated']?.toString(),

      reviewStart: json['review_start']?.toString(),
    );
  }
}