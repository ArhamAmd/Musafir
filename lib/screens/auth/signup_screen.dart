import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

import '../home/home_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() =>
      _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  String selectedRole = 'Student';

  final List<String> roles = [
    'Student',
    'Faculty',
    'Commuter',
  ];

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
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

            Padding(
              padding: const EdgeInsets.all(24),

              child: Column(
                children: [

                  Image.asset(
                    'assets/images/musafir_logo.png',
                    width: 200,
                    height: 75,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Set up your commuter profile',

                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),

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
                                child: TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },

                                  child: const Text('Sign in'),
                                ),
                              ),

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
                                    'Create account',

                                    style: TextStyle(
                                      color: AppColors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        const Text(
                          'I commute as',

                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Wrap(
                          spacing: 8,

                          children: roles.map((role) {
                            return ChoiceChip(
                              label: Text(role),

                              selected: selectedRole == role,

                              showCheckmark: false,

                              selectedColor: AppColors.primary,

                              backgroundColor: AppColors.white,

                              labelStyle: TextStyle(
                                color: selectedRole == role
                                    ? AppColors.white
                                    : AppColors.primary,
                              ),

                              onSelected: (value) {
                                setState(() {
                                  selectedRole = role;
                                });
                              },
                            );
                          }).toList(),
                        ),

                        const SizedBox(height: 20),

                        const Text('Full name'),

                        const SizedBox(height: 8),

                        CustomTextField(
                          hintText: 'Enter your full name',
                          icon: Icons.person_outline,
                          controller: nameController,
                        ),

                        const SizedBox(height: 16),

                        const Text('Email address'),

                        const SizedBox(height: 8),

                        CustomTextField(
                          hintText: 'Enter your email',
                          icon: Icons.email_outlined,
                          controller: emailController,
                          keyboardType:
                              TextInputType.emailAddress,
                        ),

                        const SizedBox(height: 16),

                        const Text('Phone number'),

                        const SizedBox(height: 8),

                        CustomTextField(
                          hintText: '+91 00000 00000',
                          icon: Icons.phone_outlined,
                          controller: phoneController,
                          keyboardType: TextInputType.phone,
                        ),

                        const SizedBox(height: 16),

                        const Text('Create password'),

                        const SizedBox(height: 8),

                        CustomTextField(
                          hintText: 'Minimum 6 characters',
                          icon: Icons.lock_outline,
                          controller: passwordController,
                          isPassword: true,
                        ),

                        const SizedBox(height: 25),

                        CustomButton(
                          text: 'Create MUSAFIR Account',

                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              Navigator.pushAndRemoveUntil(
                                context,

                                MaterialPageRoute(
                                  builder: (context) =>
                                      const HomeScreen(),
                                ),

                                (route) => false,
                              );
                            }
                          },
                        ),

                        const SizedBox(height: 16),

                        const Center(
                          child: Text(
                            'Demo only • No account is stored',

                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),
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