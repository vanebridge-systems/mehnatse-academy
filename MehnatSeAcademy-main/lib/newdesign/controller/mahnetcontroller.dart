import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mehnatse_product/newdesign/app_controller.dart';

class MehnatController extends GetxController {
  // Theme & Auth
  final isDarkMode = false.obs;
  final isLoggedIn = false.obs;
  final phoneNumber = ''.obs;
  final otpCode = ''.obs;
  final otpSent = false.obs;

  // Navigation & Course selection
  final currentIndex = 0.obs;
  final selectedCourse = Rxn<CourseModel>();
  final purchasedCourseIds = <String>['c1'].obs;

  // Promo & Payment Gateway state
  final promoApplied = false.obs;
  final selectedPaymentMethod = 'UPI'.obs; // UPI, Card, Net Banking
  final cardNumber = ''.obs;
  final cardExpiry = ''.obs;
  final cardCvv = ''.obs;
  final selectedBank = 'HDFC Bank'.obs;
  final isProcessingPayment = false.obs;

  // Inside Course tabs: 0 = Classes, 1 = Videos, 2 = PDFs
  final courseTabIndex = 0.obs;
  final activeVideoTitle = '01. Introduction & Syllabus Roadmap (HD)'.obs;
  final playbackSpeed = 1.0.obs;

  final List upcomingBanners = const [
  {
  'tag': 'UPCOMING BATCH • JAN 2027',
  'title': 'Full-Stack Flutter + LiveKit + Cloud',
  'subtitle': 'Live mentorship, weekly mock tests & interview prep',
  },
  {
  'tag': 'EARLY BIRD AD • 40% OFF',
  'title': 'GATE & Computer Instructor Crash Course',
  'subtitle': 'Recorded lectures + downloadable PDF notes included',
  },
  ];

  final List<CourseModel> courses = const [
  CourseModel(
  id: 'c1',
  title: 'Computer Anudeshak Complete Batch 2026',
  instructor: 'Prof. R. Verma',
  badge: 'LIVE + RECORDED',
  rating: 4.9,
  price: 1499,
  originalPrice: 2999,
  liveClasses: [
  'Today • 08:00 PM — OS Scheduling & Deadlocks (LiveKit Room)',
  'Tomorrow • 06:30 PM — DBMS Normalization & SQL Joins',
  ],
  videos: [
  '01. Introduction & Syllabus Roadmap (HD)',
  '02. C Pointers & Memory Layout Deep Dive',
  '03. OOP Polymorphism & Virtual Tables',
  ],
  pdfs: [
  'Unit_01_Computer_Architecture_Notes.pdf',
  'Unit_02_Operating_Systems_Mindmap.pdf',
  'Practice_Set_01_Solutions.pdf',
  ],
  ),
  CourseModel(
  id: 'c2',
  title: 'DSA, Algorithms & System Design Pro',
  instructor: 'Ananya Sharma',
  badge: 'TOP RATED',
  rating: 4.8,
  price: 1999,
  originalPrice: 3499,
  liveClasses: [
  'Wed • 07:30 PM — Graph Shortest Paths & DP Patterns',
  'Sat • 05:00 PM — Scalable Chat & Video Architecture',
  ],
  videos: [
  '01. Time Complexity & Recursion Trees',
  '02. Sliding Window & Binary Search Mastery',
  '03. Load Balancers, Caching & Sharding',
  ],
  pdfs: [
  'DSA_CheatSheet_All_Patterns.pdf',
  'System_Design_Case_Studies.pdf',
  ],
  ),
  CourseModel(
  id: 'c3',
  title: 'Python, Machine Learning & AI Foundations',
  instructor: 'Dr. K. Nair',
  badge: 'NEW BATCH',
  rating: 4.7,
  price: 1299,
  originalPrice: 2499,
  liveClasses: [
  'Thu • 08:15 PM — Linear Regression to Neural Networks',
  ],
  videos: [
  '01. NumPy, Pandas & Data Cleaning',
  '02. Supervised vs Unsupervised Models',
  ],
  pdfs: [
  'ML_Math_And_Metrics_Notes.pdf',
  'Python_Interview_Questions.pdf',
  ],
  ),
  ];

  int get payableAmount {
  final base = selectedCourse.value?.price ?? 1499;
  if (!promoApplied.value) return base;
  return (base - 300).clamp(199, base);
  }

  void toggleTheme() {
  isDarkMode.value = !isDarkMode.value;
  Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }

  void sendOtp() {
  if (phoneNumber.value.trim().length < 10) {
  Get.snackbar('Invalid Number', 'Please enter a valid 10-digit mobile number.');
  return;
  }
  otpSent.value = true;
  Get.snackbar('OTP Sent', 'Demo OTP is 4829');
  }

  void loginStudent({bool demo = false}) {
  if (!demo && otpCode.value.trim() != '4829') {
  Get.snackbar('Invalid OTP', 'Enter 4829 or tap Demo Student Login.');
  return;
  }
  isLoggedIn.value = true;
  currentIndex.value = 0;
  Get.offAllNamed('/main');
  }

  void openCoursePurchase(CourseModel course) {
  selectedCourse.value = course;
  promoApplied.value = false;
  Get.toNamed('/purchase');
  }

  void goToPaymentGateway() {
  Get.toNamed('/payment');
  }

  Future<void> completePayment() async {
  final course = selectedCourse.value;
  if (course == null) return;

  if (selectedPaymentMethod.value == 'Card') {
  if (cardNumber.value.replaceAll(' ', '').length < 12) {
  Get.snackbar('Card Details Required', 'Enter a valid card number to continue.');
  return;
  }
  }

  isProcessingPayment.value = true;
  await Future.delayed(const Duration(milliseconds: 900));
  isProcessingPayment.value = false;

  if (!purchasedCourseIds.contains(course.id)) {
  purchasedCourseIds.add(course.id);
  }
  courseTabIndex.value = 1;
  activeVideoTitle.value = course.videos.first;
  Get.snackbar('Enrollment Confirmed', '${course.title} unlocked!');
  Get.offNamed('/course-inside');
  }

  void openPurchasedCourse(CourseModel course) {
  selectedCourse.value = course;
  activeVideoTitle.value = course.videos.first;
  Get.toNamed('/course-inside');
  }
}