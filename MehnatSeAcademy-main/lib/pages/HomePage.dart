import 'package:flutter/material.dart';
import 'package:mehnatse_product/core/AppColors.dart';
import 'package:mehnatse_product/core/DesktopNavbar.dart';
import 'package:mehnatse_product/core/TopBar.dart';
import 'package:mehnatse_product/core/DrawerMenu.dart';
import 'package:mehnatse_product/core/MobileNavbar.dart';
import 'package:mehnatse_product/core/responsive.dart';
import 'package:mehnatse_product/core/widget/ExamCategoriesSection.dart';
import 'package:mehnatse_product/core/widget/SliderExample.dart';
import 'package:mehnatse_product/pages/WebsiteFooter.dart';
import 'package:mehnatse_product/pages/course/CourseListScreen.dart';
import 'package:mehnatse_product/pages/course/FilterCourses.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _coursesKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _goToCourses() {
    final target = _coursesKey.currentContext;
    if (target != null) {
      Scrollable.ensureVisible(
        target,
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubic,
        alignment: .04,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final mobile = Responsive.isMobile(context);
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      drawer: mobile ? const DrawerMenu() : null,
      body: Column(
        children: [
          const TopBar(),
          mobile ? const MobileNavbar() : const ResponsiveNavbar(),
          Expanded(
            child: Scrollbar(
              controller: _scrollController,
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    _HeroSection(onExplore: _goToCourses),
                    const SizedBox(height: 34),
                    _TrustStrip(),
                    const SizedBox(height: 54),
                    _ContentSection(
                      key: _coursesKey,
                      eyebrow: 'START LEARNING',
                      title: 'Explore our courses',
                      subtitle: 'Learn from structured lessons, expert teachers and live classes.',
                      child: const CoursePage(),
                    ),
                    const SizedBox(height: 46),
                    _ContentSection(
                      eyebrow: 'CHOOSE YOUR PATH',
                      title: 'Learn your way',
                      subtitle: 'Pick the learning format that fits your preparation.',
                      child: const FilterCourses(),
                    ),
                    const SizedBox(height: 46),
                    _ContentSection(
                      eyebrow: 'FIND YOUR GOAL',
                      title: 'Explore exam categories',
                      subtitle: 'Focused preparation for the exams that matter to you.',
                      child: const ExamCategoriesSection(),
                    ),
                    const SizedBox(height: 64),
                    const WebsiteFooter(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  final VoidCallback onExplore;
  const _HeroSection({required this.onExplore});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < 760;
    final horizontal = width < 600 ? 20.0 : width < 1100 ? 32.0 : 64.0;

    return Container(
      width: double.infinity,
      color: Theme.of(context).brightness == Brightness.dark
          ? const Color(0xFF141421)
          : const Color(0xFFF5F5FB),
      padding: EdgeInsets.fromLTRB(horizontal, compact ? 30 : 54, horizontal, 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1240),
          child: compact
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HeroCopy(onExplore: onExplore, compact: true),
                    const SizedBox(height: 26),
                    _HeroVisual(compact: true),
                  ],
                )
              : Row(
                  children: [
                    Expanded(flex: 6, child: _HeroCopy(onExplore: onExplore)),
                    const SizedBox(width: 34),
                    const Expanded(flex: 5, child: _HeroVisual()),
                  ],
                ),
        ),
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  final VoidCallback onExplore;
  final bool compact;
  const _HeroCopy({required this.onExplore, this.compact = false});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(.10),
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Text(
            'LEARN • PRACTICE • ACHIEVE',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.1,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text.rich(
          TextSpan(
            style: TextStyle(
              fontSize: compact ? 34 : 52,
              height: 1.12,
              fontWeight: FontWeight.w900,
              letterSpacing: compact ? -.8 : -1.8,
              color: dark ? Colors.white : AppColors.dark,
            ),
            children: const [
              TextSpan(text: 'Your hard work,\n'),
              TextSpan(
                text: 'your success.',
                style: TextStyle(color: AppColors.primary),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Text(
            'Build confidence with expert-led courses, engaging lessons and live learning — all in one place.',
            style: TextStyle(
              color: dark ? const Color(0xFFB6B6C8) : AppColors.muted,
              fontSize: compact ? 15 : 17,
              height: 1.65,
            ),
          ),
        ),
        const SizedBox(height: 26),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: onExplore,
              icon: const Icon(Icons.arrow_forward_rounded, size: 18),
              label: const Text('Explore courses'),
            ),
            OutlinedButton.icon(
              onPressed: onExplore,
              icon: const Icon(Icons.play_circle_outline_rounded, size: 19),
              label: const Text('Start learning'),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Wrap(
          spacing: 18,
          runSpacing: 8,
          children: [
            _MiniBenefit(icon: Icons.verified_rounded, text: 'Expert guidance'),
            _MiniBenefit(icon: Icons.devices_rounded, text: 'Learn anywhere'),
            _MiniBenefit(icon: Icons.groups_rounded, text: 'Live classes'),
          ],
        ),
      ],
    );
  }
}

class _HeroVisual extends StatelessWidget {
  final bool compact;
  const _HeroVisual({this.compact = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        minHeight: compact ? 210 : 340,
        maxHeight: compact ? 250 : 390,
      ),
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: AppColors.brandGradient,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(.22),
            blurRadius: 32,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            right: -28,
            top: -32,
            child: Container(
              width: compact ? 130 : 210,
              height: compact ? 130 : 210,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(.08),
              ),
            ),
          ),
          Positioned(
            left: 22,
            bottom: 20,
            child: Icon(
              Icons.auto_awesome_rounded,
              color: AppColors.secondary.withOpacity(.85),
              size: compact ? 36 : 54,
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: compact ? 62 : 82,
                    height: compact ? 62 : 82,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.16),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white.withOpacity(.25)),
                    ),
                    child: Icon(
                      Icons.school_rounded,
                      size: compact ? 34 : 46,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Make every study\nsession count.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      height: 1.2,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Your learning journey starts here',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withOpacity(.82),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                    decoration: BoxDecoration(
                      color: AppColors.secondary,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Text(
                      'MEHNAT SE • SUCCESS TAK',
                      style: TextStyle(
                        color: AppColors.dark,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: .8,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniBenefit extends StatelessWidget {
  final IconData icon;
  final String text;
  const _MiniBenefit({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.check_circle_rounded, size: 15, color: AppColors.success),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class _TrustStrip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final items = [
      (Icons.menu_book_rounded, 'Structured courses'),
      (Icons.video_camera_front_rounded, 'Interactive live classes'),
      (Icons.trending_up_rounded, 'Progress-focused learning'),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1050),
          child: Wrap(
            alignment: WrapAlignment.spaceEvenly,
            spacing: 24,
            runSpacing: 18,
            children: items.map((item) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(.09),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(item.$1, color: AppColors.primary, size: 21),
                ),
                const SizedBox(width: 10),
                Text(item.$2, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
              ],
            )).toList(),
          ),
        ),
      ),
    );
  }
}

class _ContentSection extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String subtitle;
  final Widget child;

  const _ContentSection({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final horizontal = width < 600 ? 16.0 : width < 1000 ? 28.0 : 58.0;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1320),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontal),
          child: Column(
            children: [
              Text(
                eyebrow,
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 9),
              Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: width < 600 ? 25 : 34,
                ),
              ),
              const SizedBox(height: 10),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 620),
                child: Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 15),
                ),
              ),
              const SizedBox(height: 28),
              child,
            ],
          ),
        ),
      ),
    );
  }
}
