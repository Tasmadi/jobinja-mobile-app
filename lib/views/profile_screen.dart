import 'package:flutter/material.dart';
import '../models/job.dart';
import '../models/user.dart';
import '../presenters/profile_presenter.dart';
import '../routes.dart';
import '../utils/app_colors.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
  });

  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  ProfilePresenter presenter = ProfilePresenter();

  User? currentUser;

  List<Job> appliedJobs = [];

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    loadProfile();
  }

  Future<void> loadProfile() async {
    setState(() {
      isLoading = true;
    });

    User? loadedUser = await presenter.getCurrentUser();
    List<Job> loadedAppliedJobs = await presenter.getAppliedJobs();

    setState(() {
      currentUser = loadedUser;
      appliedJobs = loadedAppliedJobs;
      isLoading = false;
    });
  }

  Future<void> logout() async {
    await presenter.logout();

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.login,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('پروفایل'),
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (currentUser == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('پروفایل'),
        ),
        body: const Center(
          child: Text('کاربری وارد حساب نشده است'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('پروفایل'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: AppColors.surfaceSoft,
                            child: Text(
                              currentUser!.firstName.isNotEmpty
                                  ? currentUser!.firstName[0]
                                  : 'ک',
                              style: const TextStyle(
                                fontSize: 24,
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  currentUser!.fullName,
                                  textAlign: TextAlign.right,
                                  style: const TextStyle(
                                    fontSize: 23,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if (currentUser!.title != null) ...[
                                  const SizedBox(height: 6),
                                  Text(
                                    currentUser!.title!,
                                    style: TextStyle(
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      _ProfileInfoRow(
                        icon: Icons.email_outlined,
                        title: 'ایمیل',
                        value: currentUser!.email,
                      ),
                      _ProfileInfoRow(
                        icon: Icons.phone_android_outlined,
                        title: 'شماره موبایل',
                        value: currentUser!.phoneNumber,
                        showDivider: false,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'رزومه‌های ارسال‌شده',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              appliedJobs.isEmpty
                  ? const Card(
                      child: Padding(
                        padding: EdgeInsets.all(18),
                        child: Text('هنوز برای هیچ فرصت شغلی‌ای اقدام نکرده‌اید'),
                      ),
                    )
                  : Column(
                      children: appliedJobs.map((job) {
                        return Card(
                          child: ListTile(
                            leading: const Icon(
                              Icons.check_circle_outline,
                              color: AppColors.primary,
                            ),
                            title: Text(job.title),
                            subtitle: Text(job.company.name),
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.jobDetail,
                                arguments: job.id,
                              );
                            },
                          ),
                        );
                      }).toList(),
                    ),
              const SizedBox(height: 18),
              OutlinedButton.icon(
                onPressed: logout,
                icon: const Icon(Icons.logout),
                label: const Text('خروج از حساب'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(color: AppColors.primary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileInfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final bool showDivider;

  const _ProfileInfoRow({
    required this.icon,
    required this.title,
    required this.value,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              color: AppColors.primary,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    textDirection: TextDirection.ltr,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (showDivider) ...[
          const SizedBox(height: 12),
          Divider(color: Colors.grey.shade200),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}
