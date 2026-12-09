import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

import '../home/home_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void openHome() {
    Navigator.pushAndRemoveUntil(
      context,

      MaterialPageRoute(
        builder: (context) => const HomeScreen(),
      ),

      (route) => false,
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.secondary,

      body: SafeArea(
        bottom: false,

        child: Column(
          children: [

            // Header

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 24,
              ),

              child: Column(
                children: [

                  Image.asset(
                    'assets/images/musafir_logo.png',
                       width: 240,
                       height: 100,
                       fit: BoxFit.contain,
                      ),

                  const SizedBox(height: 10),

                  const Text(
                    'KIIT & Patia Transit • Move smarter',
                    textAlign: TextAlign.center,

                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    'Your city, your journey.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            // White login section

            Expanded(
              child: Container(
                width: double.infinity,

                decoration: const BoxDecoration(
                  color: AppColors.white,

                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(30),
                  ),
                ),

                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),

                  child: Form(
                    key: formKey,

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        // Login and signup tabs

                        Container(
                          padding: const EdgeInsets.all(5),

                          decoration: BoxDecoration(
                            color: AppColors.background,

                            borderRadius:
                                BorderRadius.circular(30),

                            border: Border.all(
                              color: AppColors.border,
                            ),
                          ),

                          child: Row(
                            children: [

                              Expanded(
                                child: Container(
                                  height: 44,

                                  alignment: Alignment.center,

                                  decoration: BoxDecoration(
                                    color: AppColors.primary,

                                    borderRadius:
                                        BorderRadius.circular(25),
                                  ),

                                  child: const Text(
                                    'Sign in',

                                    style: TextStyle(
                                      color: AppColors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),

                              Expanded(
                                child: TextButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,

                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const SignupScreen(),
                                      ),
                                    );
                                  },

                                  child: const Text(
                                    'Create account',

                                    style: TextStyle(
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 30),

                        const Text(
                          'Email or KIIT ID',

                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),

                        const SizedBox(height: 10),

                        CustomTextField(
                          hintText: 'yourname@kiit.ac.in',
                          icon: Icons.email_outlined,
                          controller: emailController,
                          keyboardType:
                              TextInputType.emailAddress,
                        ),

                        const SizedBox(height: 20),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,

                          children: [

                            const Text(
                              'Password',

                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                              ),
                            ),

                            TextButton(
                              onPressed: () {
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Demo mode: use any sample password of 6+ characters.',
                                    ),
                                  ),
                                );
                              },

                              child: const Text('Forgot password?'),
                            ),
                          ],
                        ),

                        const SizedBox(height: 5),

                        CustomTextField(
                          hintText: 'Enter password',
                          icon: Icons.lock_outline,
                          controller: passwordController,
                          isPassword: true,
                        ),

                        const SizedBox(height: 28),

                        CustomButton(
                          text: 'Sign in to MUSAFIR',

                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              openHome();
                            }
                          },
                        ),

                        const SizedBox(height: 24),

                        const Row(
                          children: [
                            Expanded(child: Divider()),

                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                              ),

                              child: Text(
                                'Quick access',
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),

                            Expanded(child: Divider()),
                          ],
                        ),

                        const SizedBox(height: 20),

                        Row(
                          children: [

                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: openHome,

                                icon: const Icon(
                                  Icons.g_mobiledata,
                                  size: 30,
                                ),

                                label: const Text('Google'),
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: openHome,

                                icon: const Icon(
                                  Icons.school_outlined,
                                ),

                                label: const Text('KIIT SSO'),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        Center(
                          child: TextButton(
                            onPressed: openHome,

                            child: const Text(
                              'Continue as guest',
                            ),
                          ),
                        ),

                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}