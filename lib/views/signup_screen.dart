import 'package:flutter/material.dart';
import '../models/signup_request.dart';
import '../models/user.dart';
import '../presenters/auth_presenter.dart';
import '../utils/validators.dart';
import '../routes.dart';

class SignupScreen extends StatefulWidget {
  SignupScreen({super.key});

  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  AuthPresenter presenter = AuthPresenter();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  String? errorMessage;
  bool isLoading = false;

  Future<void> signup() async {
    if (Validators.isEmpty(firstNameController.text) ||
        Validators.isEmpty(lastNameController.text) ||
        Validators.isEmpty(emailController.text) ||
        Validators.isEmpty(phoneNumberController.text) ||
        Validators.isEmpty(passwordController.text)) {
      setState(() {
        errorMessage = 'لطفاً همه فیلدها را تکمیل کنید';
      });
      return;
    }

    if (!Validators.isValidEmail(emailController.text)) {
      setState(() {
        errorMessage = 'ایمیل وارد شده معتبر نیست';
      });
      return;
    }

    if (!Validators.isValidPhoneNumber(phoneNumberController.text)) {
      setState(() {
        errorMessage = 'شماره موبایل وارد شده معتبر نیست';
      });
      return;
    }

    if (!Validators.isValidPassword(passwordController.text)) {
      setState(() {
        errorMessage = 'رمز عبور باید حداقل ۶ کاراکتر باشد';
      });
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    SignupRequest request = SignupRequest(
      firstName: firstNameController.text,
      lastName: lastNameController.text,
      email: emailController.text,
      phoneNumber: phoneNumberController.text,
      password: passwordController.text,
    );

    User? user = await presenter.signup(request);

    if (user == null) {
      setState(() {
        isLoading = false;
        errorMessage = 'این ایمیل قبلاً ثبت شده است';
      });
      return;
    }

    setState(() {
      isLoading = false;
    });

    Navigator.pushReplacementNamed(context, AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ثبت‌نام'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'ساخت حساب کاربری',
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'اطلاعات خود را وارد کنید تا حساب کارجویی شما ساخته شود',
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Colors.grey.shade700,
                ),
              ),
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: firstNameController,
                              textAlign: TextAlign.right,
                              decoration: const InputDecoration(
                                labelText: 'نام',
                                prefixIcon: Icon(Icons.person_outline),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              controller: lastNameController,
                              textAlign: TextAlign.right,
                              decoration: const InputDecoration(
                                labelText: 'نام خانوادگی',
                                prefixIcon: Icon(Icons.badge_outlined),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        textAlign: TextAlign.right,
                        textDirection: TextDirection.ltr,
                        decoration: const InputDecoration(
                          labelText: 'ایمیل',
                          prefixIcon: Icon(Icons.email_outlined),
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: phoneNumberController,
                        keyboardType: TextInputType.phone,
                        textAlign: TextAlign.right,
                        textDirection: TextDirection.ltr,
                        decoration: const InputDecoration(
                          labelText: 'شماره موبایل',
                          prefixIcon: Icon(Icons.phone_android_outlined),
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: passwordController,
                        obscureText: true,
                        textAlign: TextAlign.right,
                        decoration: const InputDecoration(
                          labelText: 'رمز عبور',
                          prefixIcon: Icon(Icons.lock_outline),
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: isLoading ? null : signup,
                          child: isLoading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text('ثبت‌نام'),
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                Navigator.pop(context);
                              },
                        child: const Text('حساب دارید؟ وارد شوید'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if (errorMessage != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    errorMessage!,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: Colors.red.shade700,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneNumberController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
