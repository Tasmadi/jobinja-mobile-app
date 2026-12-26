import 'package:flutter/material.dart';
import '../models/job.dart';
import '../presenters/job_presenter.dart';
import '../routes.dart';
import '../utils/app_colors.dart';

class JobDetailScreen extends StatefulWidget {
  final String jobId;

  JobDetailScreen({
    super.key,
    required this.jobId,
  });

  State<JobDetailScreen> createState() => _JobDetailScreenState();
}

class _JobDetailScreenState extends State<JobDetailScreen> {
  JobPresenter presenter = JobPresenter();
  Job? job;
  bool isLoading = false;
  bool isApplying = false;

  @override
  void initState() {
    super.initState();

    loadJob();
  }

  Future<void> loadJob() async {
    setState(() {
      isLoading = true;
    });

    Job? loadedJob = await presenter.loadJobById(widget.jobId);

    setState(() {
      job = loadedJob;
      isLoading = false;
    });
  }

  Future<void> applyForJob() async {
    setState(() {
      isApplying = true;
    });

    bool isOk = await presenter.applyForJob(widget.jobId);

    setState(() {
      isApplying = false;
    });

    if (isOk) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('رزومه شما با موفقیت ارسال شد'),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('قبلاً برای این فرصت شغلی اقدام کرده‌اید یا وارد حساب نشده‌اید'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('جزئیات فرصت شغلی'),
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (job == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('جزئیات فرصت شغلی'),
        ),
        body: const Center(
          child: Text('فرصت شغلی پیدا نشد'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('جزئیات فرصت شغلی'),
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
                      Text(
                        job!.title,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.company,
                            arguments: job!.company.slug,
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceSoft,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.business_outlined,
                                color: AppColors.primary,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  job!.company.name,
                                  style: const TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const Icon(
                                Icons.chevron_left,
                                color: AppColors.primary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      _DetailItem(
                        icon: Icons.location_on_outlined,
                        title: 'موقعیت',
                        value: job!.location.display,
                      ),
                      _DetailItem(
                        icon: Icons.work_outline,
                        title: 'نوع همکاری',
                        value: job!.contractType,
                      ),
                      _DetailItem(
                        icon: Icons.payments_outlined,
                        title: 'حقوق',
                        value: job!.salary.display,
                      ),
                      _DetailItem(
                        icon: Icons.trending_up,
                        title: 'سطح تجربه',
                        value: job!.experienceLevel,
                      ),
                      _DetailItem(
                        icon: Icons.home_work_outlined,
                        title: 'امکان دورکاری',
                        value: job!.isRemote ? 'دارد' : 'ندارد',
                      ),
                      _DetailItem(
                        icon: Icons.calendar_month_outlined,
                        title: 'تاریخ انتشار',
                        value: job!.publishedAt,
                        showDivider: false,
                      ),
                    ],
                  ),
                ),
              ),
              if (job!.description != null) ...[
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'شرح موقعیت شغلی',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          job!.description!,
                          textAlign: TextAlign.right,
                          style: const TextStyle(height: 1.6),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              if (job!.skills.isNotEmpty) ...[
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'مهارت‌های مورد نیاز',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: job!.skills.map((skill) {
                            return Chip(
                              backgroundColor: AppColors.surfaceSoft,
                              label: Text(skill),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: isApplying ? null : applyForJob,
                child: isApplying
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : const Text('ارسال رزومه'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final bool showDivider;

  const _DetailItem({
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
              size: 22,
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
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 15,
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
