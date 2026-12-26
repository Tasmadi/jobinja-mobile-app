import 'package:flutter/material.dart';
import '../models/company.dart';
import '../presenters/company_presenter.dart';
import '../widgets/job_card.dart';
import '../models/job.dart';
import '../routes.dart';
import '../utils/app_colors.dart';

class CompanyScreen extends StatefulWidget {
  final String companySlug;

  CompanyScreen({
    super.key,
    required this.companySlug,
  });

  State<CompanyScreen> createState() => _CompanyScreenState();
}

class _CompanyScreenState extends State<CompanyScreen> {
  CompanyPresenter companyPresenter = CompanyPresenter();
  Company? company;
  List<Job> jobs = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    loadCompany();
  }

  Future<void> loadCompany() async {
    setState(() {
      isLoading = true;
    });

    Company? loadedCompany =
        await companyPresenter.getCompanyBySlug(widget.companySlug);

    List<Job> loadedJobs = [];

    if (loadedCompany != null) {
      loadedJobs = await companyPresenter.getJobsByCompany(loadedCompany);
    }

    setState(() {
      company = loadedCompany;
      jobs = loadedJobs;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('شرکت'),
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (company == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('شرکت'),
        ),
        body: const Center(
          child: Text('شرکت مورد نظر پیدا نشد'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(company!.name),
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
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: AppColors.surfaceSoft,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: const Icon(
                              Icons.business_outlined,
                              color: AppColors.primary,
                              size: 30,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  company!.name,
                                  textAlign: TextAlign.right,
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  company!.industry,
                                  style: TextStyle(
                                    color: Colors.grey.shade700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      if (company!.size != null)
                        _CompanyInfoRow(
                          icon: Icons.groups_outlined,
                          title: 'اندازه شرکت',
                          value: company!.size!,
                        ),
                      if (company!.location != null)
                        _CompanyInfoRow(
                          icon: Icons.location_on_outlined,
                          title: 'موقعیت',
                          value: company!.location!,
                          showDivider: false,
                        ),
                    ],
                  ),
                ),
              ),
              if (company!.about != null) ...[
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'درباره شرکت',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          company!.about!,
                          textAlign: TextAlign.right,
                          style: const TextStyle(height: 1.6),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 16),
              const Text(
                'فرصت‌های شغلی این شرکت',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              jobs.isEmpty
                  ? const Card(
                      child: Padding(
                        padding: EdgeInsets.all(18),
                        child: Text('فعلاً فرصت شغلی‌ای برای این شرکت ثبت نشده است'),
                      ),
                    )
                  : Column(
                      children: jobs.map((job) {
                        return JobCard(
                          job: job,
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.jobDetail,
                              arguments: job.id,
                            );
                          },
                        );
                      }).toList(),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CompanyInfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final bool showDivider;

  const _CompanyInfoRow({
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
