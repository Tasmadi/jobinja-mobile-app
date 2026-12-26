import 'package:flutter/material.dart';
import '../models/login_request.dart';
import '../models/user.dart';
import '../presenters/auth_presenter.dart';
import '../utils/validators.dart';
import '../routes.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  AuthPresenter presenter = AuthPresenter();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  String? errorMessage;
  bool isLoading = false;

  Future<void> login() async {
    if (Validators.isEmpty(emailController.text) ||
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

    LoginRequest request = LoginRequest(
      email: emailController.text,
      password: passwordController.text,
    );

    User? user = await presenter.login(request);

    if (user == null) {
      setState(() {
        isLoading = false;
        errorMessage = 'ایمیل یا رمز عبور اشتباه است';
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
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 48),
              const Text(
                'ورود به جابینجا',
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'برای مشاهده فرصت‌های شغلی وارد حساب خود شوید',
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 28),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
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
                          onPressed: isLoading ? null : login,
                          child: isLoading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text('ورود'),
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                Navigator.pushNamed(context, AppRoutes.signup);
                              },
                        child: const Text('حساب کاربری ندارید؟ ثبت‌نام کنید'),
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
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
