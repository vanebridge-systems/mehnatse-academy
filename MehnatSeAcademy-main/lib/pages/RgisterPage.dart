import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mehnatse_product/core/ContantStrngs.dart';
import 'package:mehnatse_product/pages/LoginPage.dart';

import '../controller/auth/register_controller.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  late AnimationController animationController;
  late Animation<double> fadeAnimation;
  late Animation<Offset> slideAnimation;
  RegisterController controller= Get.find();
  @override
  void initState() {
    super.initState();

    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    fadeAnimation = CurvedAnimation(
      parent: animationController,
      curve: Curves.easeIn,
    );

    slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.12),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: animationController,
        curve: Curves.easeOutCubic,
      ),
    );

    animationController.forward();
  }

  @override
  void dispose() {
    animationController.dispose();

    nameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.dispose();
  }

  void registerUser() {
    if (_formKey.currentState!.validate()) {
      controller.register(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        mobile: mobileController.text.trim(),
        password: passwordController.text,
      );
    }

}




  Widget registrationForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          // Icon
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 1000),
            curve: Curves.elasticOut,
            builder: (context, value, child) {
              return Transform.scale(
                scale: value,
                child: Container(
                  height: 70,
                  width: 70,
                  decoration: BoxDecoration(
                    color: const Color(0xFFECEBFF),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person_add_alt_1,
                    size: 35,
                    color: const Color(0xFF625CEB),
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 15),

          const Text(
            "Create Account",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            "Register your account",
            style: TextStyle(
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 25),

          // Name
          TextFormField(
            controller: nameController,
            keyboardType: TextInputType.name,
            decoration: inputDecoration(
              label: "Full Name",
              hint: "Enter your name",
              icon: Icons.person_outline,
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Please enter your name";
              }

              if (value.trim().length < 3) {
                return "Minimum 3 characters";
              }

              return null;
            },
          ),

          const SizedBox(height: 16),

          // Email
          TextFormField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: inputDecoration(
              label: "Email",
              hint: "Enter your email",
              icon: Icons.email_outlined,
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Please enter email";
              }

              if (!RegExp(
                r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
              ).hasMatch(value.trim())) {
                return "Enter valid email";
              }

              return null;
            },
          ),

          const SizedBox(height: 16),

          // Mobile
          TextFormField(
            controller: mobileController,
            keyboardType: TextInputType.number,
            maxLength: 10,
            decoration: inputDecoration(
              label: "Mobile Number",
              hint: "Enter mobile number",
              icon: Icons.phone_outlined,
            ).copyWith(
              counterText: "",
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Please enter mobile number";
              }

              if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
                return "Enter valid 10 digit number";
              }

              return null;
            },
          ),

          const SizedBox(height: 16),

          // Password
          TextFormField(
            controller: passwordController,
            obscureText: obscurePassword,
            decoration: inputDecoration(
              label: "Password",
              hint: "Enter password",
              icon: Icons.lock_outline,
              suffixIcon: IconButton(
                icon: Icon(
                  obscurePassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    obscurePassword = !obscurePassword;
                  });
                },
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Please enter password";
              }

              if (value.length < 6) {
                return "Minimum 6 characters";
              }

              return null;
            },
          ),

          const SizedBox(height: 16),

          // Confirm Password
          TextFormField(
            controller: confirmPasswordController,
            obscureText: obscureConfirmPassword,
            decoration: inputDecoration(
              label: "Confirm Password",
              hint: "Re-enter password",
              icon: Icons.lock_reset_outlined,
              suffixIcon: IconButton(
                icon: Icon(
                  obscureConfirmPassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    obscureConfirmPassword =
                    !obscureConfirmPassword;
                  });
                },
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Please confirm password";
              }

              if (value != passwordController.text) {
                return "Passwords do not match";
              }

              return null;
            },
          ),

          const SizedBox(height: 25),

          // Register
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: registerUser,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF625CEB),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child:  Text(Contantstrngs.register,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                   LoginPage(),
                ),
              );
            },
            child: const Text(
              "Already have an account? Login",
            ),
          ),
        ],
      ),
    );
  }
  InputDecoration inputDecoration({
    required String label,
    required IconData icon,
    Widget? suffixIcon,
    required String hint,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon),
      suffixIcon: suffixIcon,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 16,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: const Color(0xFF625CEB),
          width: 2,
        ),
      ),
    );
  }


  Widget leftSection() {
    return Expanded(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff1976D2),
              Color(0xff42A5F5),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(
                  Icons.school_outlined,
                  size: 100,
                  color: Colors.white,
                ),

                SizedBox(height: 25),

                Text(
                  "Welcome!",
                  style: TextStyle(
                    fontSize: 42,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 12),

                Text(
                  "Create your account and\nstart your journey with us.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white70,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget formSection(double width) {
    return SizedBox(
      width: width,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 500,
          ),
          child: registrationForm(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          // ==============================
          // MOBILE
          // ==============================

          if (width < 600) {
            return SafeArea(
              child: FadeTransition(
                opacity: fadeAnimation,
                child: SlideTransition(
                  position: slideAnimation,
                  child: formSection(width),
                ),
              ),
            );
          }

          // ==============================
          // TABLET
          // ==============================

          if (width < 1000) {
            return Center(
              child: FadeTransition(
                opacity: fadeAnimation,
                child: SlideTransition(
                  position: slideAnimation,
                  child: Container(
                    width: width * 0.75,
                    constraints: const BoxConstraints(
                      maxWidth: 600,
                    ),
                    margin: const EdgeInsets.symmetric(
                      vertical: 30,
                    ),
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: 20,
                          spreadRadius: 2,
                          color: Colors.black12,
                        ),
                      ],
                    ),
                    child: SingleChildScrollView(
                      child: registrationForm(),
                    ),
                  ),
                ),
              ),
            );
          }

          // ==============================
          // DESKTOP
          // ==============================

          return Row(
            children: [
              leftSection(),

              Expanded(
                child: FadeTransition(
                  opacity: fadeAnimation,
                  child: SlideTransition(
                    position: slideAnimation,
                    child: formSection(
                      width * 0.45,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}