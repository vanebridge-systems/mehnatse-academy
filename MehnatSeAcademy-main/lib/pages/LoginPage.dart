import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final isDarkMode = false.obs;
  final authMode = 'OTP'.obs; // 'OTP' or 'Email'
  final otpSent = false.obs;
  final obscurePassword = true.obs;
  final isLoading = false.obs;

  final phoneController = TextEditingController();
  final otpController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }

  void switchAuthMode(String mode) {
    authMode.value = mode;
    otpSent.value = false;
  }

  void requestOtp() {
    final phone = phoneController.text.trim();
    if (phone.length < 10) {
      Get.snackbar('Mobile Number Required', 'Please enter a valid 10-digit number.');
      return;
    }
    otpSent.value = true;
    otpController.text = '4829'; // Prefilled helper for quick testing
    Get.snackbar('OTP Sent', 'Verification code 4829 sent to +91 $phone');
  }

  Future<void> submitLogin({bool isDemo = false}) async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 500));
    isLoading.value = false;

    if (!isDemo && authMode.value == 'OTP' && otpController.text.trim() != '4829') {
      Get.snackbar('Invalid OTP', 'Use OTP 4829 or tap Instant Demo Login.');
      return;
    }

    Get.snackbar('Welcome Back', 'Signed in to MehnatSe Student 2.0');
    Get.offAllNamed('/main');
  }

  @override
  void onClose() {
    phoneController.dispose();
    otpController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}

class LoginPage extends GetResponsiveView<LoginController> {
   LoginPage({super.key});

  @override
  Widget? builder() {
    if (screen.isDesktop) {
      return _buildDesktopLayout();
    }
    if (screen.isTablet) {
      return _buildTabletLayout();
    }
    return _buildMobileLayout();
  }

  Widget _buildMobileLayout() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MehnatSe 2.0'),
        actions: [_buildThemeAction()],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildBrandBanner(compact: true),
              const SizedBox(height: 16),
              _buildAuthCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabletLayout() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MehnatSe Student 2.0 • Tablet'),
        actions: [_buildThemeAction()],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildBrandBanner(compact: true),
                const SizedBox(height: 20),
                _buildAuthCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Scaffold(
      body: Row(
        children: [
          Expanded(
            flex: 5,
            child: Container(
              color: const Color(0xFF312E81),
              padding: const EdgeInsets.all(40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'MEHNATSE STUDENT 2.0',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.1,
                        ),
                      ),
                      _buildThemeAction(forceLightIcon: true),
                    ],
                  ),
                  const Spacer(),
                  _buildBrandBanner(compact: false),
                  const Spacer(),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(36),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: _buildAuthCard(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThemeAction({bool forceLightIcon = false}) {
    return Obx(() {
      final isDark = controller.isDarkMode.value;
      return IconButton(
        tooltip: 'Toggle Theme',
        onPressed: controller.toggleTheme,
        icon: Icon(
          isDark ? Icons.wb_sunny_outlined : Icons.dark_mode_outlined,
          color: forceLightIcon ? Colors.white : null,
        ),
      );
    });
  }

  Widget _buildBrandBanner({required bool compact}) {
    return Container(
      padding: EdgeInsets.all(compact ? 18 : 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFF4F46E5), Color(0xFF0F766E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Text(
              'LIVEKIT CLASSES • VIDEOS • PDF NOTES',
              style: TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(height: compact ? 10 : 16),
          Text(
            'Learn Smarter on Any Screen',
            style: TextStyle(
              color: Colors.white,
              fontSize: compact ? 20 : 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Access batches, HD recordings, study PDFs, and mock tests across mobile, tablet, and Chrome.',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.88),
              fontSize: compact ? 13 : 15,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAuthCard() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: Get.theme.dividerColor),
      ),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Obx(() {
          final isOtp = controller.authMode.value == 'OTP';
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Student Login',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text(
                'Choose your preferred sign-in method',
                style: TextStyle(fontSize: 13),
              ),
              const SizedBox(height: 16),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'OTP', label: Text('Mobile OTP')),
                  ButtonSegment(value: 'Email', label: Text('Email Login')),
                ],
                selected: {controller.authMode.value},
                onSelectionChanged: (selection) => controller.switchAuthMode(selection.first),
              ),
              const SizedBox(height: 18),
              if (isOtp) ..._buildOtpFields() else ..._buildEmailFields(),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: controller.isLoading.value
                    ? null
                    : () => controller.submitLogin(isDemo: true),
                icon: const Icon(Icons.bolt_outlined),
                label: const Text('Instant Demo Student Login'),
              ),
            ],
          );
        }),
      ),
    );
  }

  List<Widget> _buildOtpFields() {
    return [
      TextField(
        controller: controller.phoneController,
        keyboardType: TextInputType.phone,
        decoration: const InputDecoration(
          prefixText: '+91  ',
          labelText: 'Mobile Number',
          hintText: '9876543210',
          border: OutlineInputBorder(),
        ),
      ),
      const SizedBox(height: 12),
      if (controller.otpSent.value) ...[
        TextField(
          controller: controller.otpController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: '4-Digit OTP',
            hintText: '4829',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 14),
        FilledButton(
          onPressed: controller.isLoading.value ? null : () => controller.submitLogin(),
          child: Text(controller.isLoading.value ? 'Signing in...' : 'Verify & Login'),
        ),
      ] else ...[
        FilledButton(
          onPressed: controller.requestOtp,
          child: const Text('Send OTP'),
        ),
      ],
    ];
  }

  List<Widget> _buildEmailFields() {
    return [
      TextField(
        controller: controller.emailController,
        keyboardType: TextInputType.emailAddress,
        decoration: const InputDecoration(
          labelText: 'Student Email',
          hintText: 'student@mehnatse.in',
          border: OutlineInputBorder(),
        ),
      ),
      const SizedBox(height: 12),
      Obx(
            () => TextField(
          controller: controller.passwordController,
          obscureText: controller.obscurePassword.value,
          decoration: InputDecoration(
            labelText: 'Password',
            border: const OutlineInputBorder(),
            suffixIcon: IconButton(
              onPressed: () => controller.obscurePassword.toggle(),
              icon: Icon(
                controller.obscurePassword.value ? Icons.visibility : Icons.visibility_off,
              ),
            ),
          ),
        ),
      ),
      const SizedBox(height: 14),
      FilledButton(
        onPressed: controller.isLoading.value ? null : () => controller.submitLogin(),
        child: Text(controller.isLoading.value ? 'Signing in...' : 'Login with Email'),
      ),
    ];
  }
}