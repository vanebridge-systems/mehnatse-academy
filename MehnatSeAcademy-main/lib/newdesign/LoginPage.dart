import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mehnatse_product/newdesign/controller/mahnetcontroller.dart';
class LoginPage extends GetResponsiveView<MehnatController> {
   LoginPage({super.key});

  @override
  Widget? builder() {
    if (screen.isDesktop) {
      return _buildDesktopLogin();
    }
    if (screen.isTablet) {
      return _buildTabletLogin();
    }
    return _buildMobileLogin();
  }

  Widget _buildMobileLogin() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MehnatSe Student 2.0'),
        actions: [_themeButton()],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: _buildLoginCard(maxWidth: double.infinity),
      ),
    );
  }

  Widget _buildTabletLogin() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MehnatSe Student 2.0 • Tablet'),
        actions: [_themeButton()],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: _buildLoginCard(maxWidth: 500),
        ),
      ),
    );
  }

  Widget _buildDesktopLogin() {
    return Scaffold(
      body: Row(
        children: [
          Expanded(
            flex: 5,
            child: Container(
              color: const Color(0xFF4F46E5),
              padding: const EdgeInsets.all(48),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'MehnatSe Student 2.0',
                    style: TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'LiveKit classrooms, recorded lectures, downloadable PDF notes, and mock tests across mobile, tablet, and Chrome.',
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(32),
                child: _buildLoginCard(maxWidth: 420),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _themeButton() {
    return IconButton(
      onPressed: controller.toggleTheme,
      icon: Obx(() => Icon(controller.isDarkMode.value ? Icons.light_mode : Icons.dark_mode)),
    );
  }

  Widget _buildLoginCard({required double maxWidth}) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Obx(
                () => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Student Sign In', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                const Text('Login with your mobile number & OTP'),
                const SizedBox(height: 20),
                TextField(
                  keyboardType: TextInputType.phone,
                  onChanged: (val) => controller.phoneNumber.value = val,
                  decoration: const InputDecoration(
                    prefixText: '+91 ',
                    labelText: 'Mobile Number',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                if (controller.otpSent.value) ...[
                  TextField(
                    keyboardType: TextInputType.number,
                    onChanged: (val) => controller.otpCode.value = val,
                    decoration: const InputDecoration(
                      labelText: 'Enter 4-Digit OTP (Demo: 4829)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 14),
                  FilledButton(
                    onPressed: () => controller.loginStudent(),
                    child: const Text('Verify & Continue'),
                  ),
                ] else ...[
                  FilledButton(
                    onPressed: controller.sendOtp,
                    child: const Text('Send OTP'),
                  ),
                ],
                const SizedBox(height: 10),
                OutlinedButton(
                  onPressed: () => controller.loginStudent(demo: true),
                  child: const Text('Demo Student Login'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}