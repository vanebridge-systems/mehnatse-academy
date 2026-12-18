import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mehnatse_product/newdesign/controller/mahnetcontroller.dart';
class ResponsiveShellPage extends GetResponsiveView<MehnatController> {
   ResponsiveShellPage({super.key});

  @override
  Widget? builder() {
    if (screen.isDesktop) {
      return _buildDesktopShell();
    }
    if (screen.isTablet) {
      return _buildTabletShell();
    }
    return _buildMobileShell();
  }

  Widget _buildMobileShell() {
    return Obx(
          () => Scaffold(
        appBar: AppBar(
          title: Text(_titles[controller.currentIndex.value]),
          actions: [
            IconButton(
              onPressed: controller.toggleTheme,
              icon: Icon(controller.isDarkMode.value ? Icons.light_mode : Icons.dark_mode),
            ),
          ],
        ),
        body: _buildActivePage(columns: 1),
        bottomNavigationBar: NavigationBar(
          selectedIndex: controller.currentIndex.value,
          onDestinationSelected: (idx) => controller.currentIndex.value = idx,
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.explore_outlined), label: 'Courses'),
            NavigationDestination(icon: Icon(Icons.library_books_outlined), label: 'Purchased'),
          ],
        ),
      ),
    );
  }

  Widget _buildTabletShell() {
    return Obx(
          () => Scaffold(
        appBar: AppBar(
          title: Text('MehnatSe 2.0 • ${_titles[controller.currentIndex.value]}'),
          actions: [
            IconButton(
              onPressed: controller.toggleTheme,
              icon: Icon(controller.isDarkMode.value ? Icons.light_mode : Icons.dark_mode),
            ),
          ],
        ),
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: controller.currentIndex.value,
              onDestinationSelected: (idx) => controller.currentIndex.value = idx,
              labelType: NavigationRailLabelType.all,
              destinations: const [
                NavigationRailDestination(icon: Icon(Icons.home_outlined), label: Text('Home')),
                NavigationRailDestination(icon: Icon(Icons.explore_outlined), label: Text('Courses')),
                NavigationRailDestination(icon: Icon(Icons.library_books_outlined), label: Text('Purchased')),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: _buildActivePage(columns: 2)),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopShell() {
    return Obx(
          () => Scaffold(
        body: Row(
          children: [
            Container(
              width: 240,
              color: Theme.of(Get.context!).colorScheme.surfaceContainerLow,
              child: Column(
                children: [
                  const SizedBox(height: 24),
                  const Text(
                    'MehnatSe 2.0',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  _navTile(0, Icons.home_outlined, 'Home & Ads'),
                  _navTile(1, Icons.explore_outlined, 'All Courses'),
                  _navTile(2, Icons.library_books_outlined, 'My Purchased'),
                  const Spacer(),
                  ListTile(
                    leading: Icon(controller.isDarkMode.value ? Icons.light_mode : Icons.dark_mode),
                    title: Text(controller.isDarkMode.value ? 'Light Mode' : 'Dark Mode'),
                    onTap: controller.toggleTheme,
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
            const VerticalDivider(width: 1),
            Expanded(child: _buildActivePage(columns: 3)),
          ],
        ),
      ),
    );
  }

  Widget _navTile(int idx, IconData icon, String label) {
    final selected = controller.currentIndex.value == idx;
    return ListTile(
      selected: selected,
      leading: Icon(icon),
      title: Text(label),
      onTap: () => controller.currentIndex.value = idx,
    );
  }

  Widget _buildActivePage({required int columns}) {
    if (controller.currentIndex.value == 0) {
      return _buildHomeWithBannersAndAds();
    }
    if (controller.currentIndex.value == 1) {
      return _buildCoursesCatalog(columns: columns);
    }
    return _buildPurchasedCourses(columns: columns);
  }

  Widget _buildHomeWithBannersAndAds() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Upcoming Courses & Batch Ads',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...controller.upcomingBanners.map(
              (banner) => Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: const LinearGradient(
                  colors: [Color(0xFF4F46E5), Color(0xFF0D9488)],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    banner['tag']!,
                    style: const TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    banner['title']!,
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(banner['subtitle']!, style: const TextStyle(color: Colors.white70)),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => controller.currentIndex.value = 1,
                    child: const Text('Explore Batch'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCoursesCatalog({required int columns}) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisExtent: 195,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: controller.courses.length,
      itemBuilder: (context, index) {
        final course = controller.courses[index];
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(course.badge, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(course.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text('By ${course.instructor} • ★ ${course.rating}'),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('₹${course.price}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                    FilledButton(
                      onPressed: () => controller.openCoursePurchase(course),
                      child: const Text('Buy Course'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPurchasedCourses({required int columns}) {
    return Obx(() {
      final owned = controller.courses
          .where((c) => controller.purchasedCourseIds.contains(c.id))
          .toList();
      if (owned.isEmpty) {
        return const Center(child: Text('No purchased courses yet.'));
      }
      return GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: columns,
          mainAxisExtent: 170,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: owned.length,
        itemBuilder: (context, index) {
          final course = owned[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(course.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 6),
                  Text('${course.videos.length} Videos • ${course.pdfs.length} PDFs • ${course.liveClasses.length} Live'),
                  const Spacer(),
                  FilledButton(
                    onPressed: () => controller.openPurchasedCourse(course),
                    child: const Text('Open Course'),
                  ),
                ],
              ),
            ),
          );
        },
      );
    });
  }

  static const List<String> _titles = ['Home & Ads', 'Courses Store', 'Purchased Courses'];
}