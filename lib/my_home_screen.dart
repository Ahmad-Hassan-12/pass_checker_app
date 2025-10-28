import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pass_checker_app/home_controller.dart';

class MyHomeScreen extends StatefulWidget {
  const MyHomeScreen({super.key});

  @override
  State<MyHomeScreen> createState() => _MyHomeScreenState();
}

class _MyHomeScreenState extends State<MyHomeScreen>
    with SingleTickerProviderStateMixin {
  final HomeController controller = Get.put(HomeController());
  final FocusNode focusNode = FocusNode();

  bool _isPasswordVisible = false;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(seconds: 4),
        curve: Curves.linear,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.blue.shade100,
              Colors.white,
              Colors.blue.shade50,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: GetBuilder<HomeController>(
                builder: (controller) {
                  double time = controller.calculateCrackTime();
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: 1),
                        duration: const Duration(seconds: 2),
                        builder: (context, value, child) {
                          return Opacity(
                            opacity: value,
                            child: Transform.translate(
                              offset: Offset(0, (1 - value) * -30),
                              child: child,
                            ),
                          );
                        },
                        child: const Text(
                          'Password Checker.',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.blueAccent,
                            letterSpacing: 1,
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeOut,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 0, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              if (focusNode.hasFocus)
                                BoxShadow(
                                  color: Colors.blueAccent.withOpacity(0.4),
                                  blurRadius: 25,
                                  spreadRadius: 1,
                                ),
                            ],
                          ),
                          child: TextFormField(
                            focusNode: focusNode,
                            cursorColor: Colors.blueAccent,
                            obscureText: !_isPasswordVisible,
                            onChanged: controller.checkPassword,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 15, horizontal: 0),
                              hintText: 'Enter your password...',
                              hintStyle: TextStyle(
                                color: Colors.grey.shade500,
                                fontSize: 12,
                              ),
                              border: InputBorder.none,
                              prefixIcon: const Icon(
                                Icons.lock_outline,
                                color: Colors.blueAccent,
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _isPasswordVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  color: Colors.blueAccent,
                                  size: 18,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _isPasswordVisible = !_isPasswordVisible;
                                  });
                                },
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildAnimatedCheck(
                              text: 'At least one uppercase letter',
                              isValid: controller.hasUppercase,
                              delay: 400,
                            ),
                            _buildAnimatedCheck(
                              text: 'At least one lowercase letter',
                              isValid: controller.hasLowercase,
                              delay: 400,
                            ),
                            _buildAnimatedCheck(
                              text: 'At least one number',
                              isValid: controller.hasNumber,
                              delay: 400,
                            ),
                            _buildAnimatedCheck(
                              text: 'At least one special character',
                              isValid: controller.hasSpecial,
                              delay: 400,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      // 🔹 Auto Display Crack Time Instead of Button
                      if (controller.password.isNotEmpty)
                        Column(
                          children: [
                            // const Text(
                            //   'Password Crack Time',
                            //   style: TextStyle(
                            //     fontSize: 14,
                            //     fontWeight: FontWeight.bold,
                            //     color: Colors.blueAccent,
                            //   ),
                            // ),
                            // const SizedBox(height: 8),
                            // Text(
                            //   'Formula: (68 ^ length) / (10 ^ 3)',
                            //   style: TextStyle(
                            //     fontSize: 11,
                            //     color: Colors.grey.shade700,
                            //   ),
                            // ),
                            // const SizedBox(height: 10),
                            Text(
                              'Password Length: ${controller.password.length}',
                              style: const TextStyle(fontSize: 12),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              'Estimated Time: ${time.toStringAsFixed(2)} seconds',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedCheck({
    required String text,
    required bool isValid,
    required int delay,
  }) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 400),
      tween: Tween(begin: 0, end: 1),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, (1 - value) * 10),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
              margin: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 10,
                    width: 10,
                    decoration: BoxDecoration(
                      color: isValid ? Colors.green : Colors.grey.shade400,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 300),
                    style: TextStyle(
                      fontSize: 12,
                      color: isValid
                          ? Colors.green.shade700
                          : Colors.grey.shade600,
                      fontWeight: isValid ? FontWeight.w600 : FontWeight.w400,
                    ),
                    child: Text(text),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
