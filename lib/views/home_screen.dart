import 'package:flutter/material.dart';

import '../models/job.dart';
import '../presenters/job_presenter.dart';
import '../routes.dart';
import '../utils/app_colors.dart';
import '../widgets/job_card.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  JobPresenter presenter = JobPresenter();

  List<Job> jobs = [];
  TextEditingController searchController = TextEditingController();

  String selectedLocation = 'همه';
  String selectedContractType = 'همه';

  List<String> locations = [
    'همه',
    'تهران',
    'اصفهان',
    'شیراز',
  ];

  List<String> contractTypes = [
    'همه',
    'تمام وقت',
    'دورکاری',
  ];

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    loadHomeData();

    searchController.addListener(() {
      applyFilters();
    });
  }

  Future<void> loadHomeData() async {
    setState(() {
      isLoading = true;
    });

    List<Job> loadedJobs = await presenter.loadJobs();
    List<String> loadedLocations = await presenter.getJobLocations();

    setState(() {
      jobs = loadedJobs;
      locations = loadedLocations;
      isLoading = false;
    });
  }

  Future<void> applyFilters() async {
    List<Job> filteredJobs = await presenter.searchJobs(
      keyword: searchController.text,
      location: selectedLocation,
      contractType: selectedContractType,
    );

    if (!mounted) {
      return;
    }

    setState(() {
      jobs = filteredJobs;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: SizedBox(
          height: 34,
          child: Image.asset(
            'assets/images/jobinja_logo.png',
            fit: BoxFit.contain,
            alignment: Alignment.centerRight,
          ),
        ),
        actions: [
          TextButton.icon(
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.profile);
            },
            icon: const Icon(Icons.person_outline_rounded),
            label: const Text('پروفایل'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 18),
              decoration: const BoxDecoration(
                gradient: AppColors.brandGradient,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    alignment: Alignment.center,
                    child: Image.asset(
                      'assets/images/jobinja_logo.png',
                      height: 52,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'جست‌وجوی فرصت‌های شغلی',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'کاریابی آنلاین، ارسال رزومه و مشاهده آگهی‌های استخدامی',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    margin: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          TextField(
                            controller: searchController,
                            textAlign: TextAlign.right,
                            textDirection: TextDirection.rtl,
                            decoration: const InputDecoration(
                              hintText: 'عنوان شغلی، نام شرکت یا مهارت',
                              prefixIcon: Icon(Icons.search),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: DropdownButtonFormField<String>(
                                  value: selectedLocation,
                                  isExpanded: true,
                                  dropdownColor: AppColors.surface,
                                  decoration: const InputDecoration(
                                    hintText: 'استان یا شهر',
                                    prefixIcon: Icon(Icons.location_on_outlined),
                                  ),
                                  items: locations.map((String location) {
                                    return DropdownMenuItem<String>(
                                      value: location,
                                      child: Text(location),
                                    );
                                  }).toList(),
                                  onChanged: (String? value) {
                                    if (value == null) {
                                      return;
                                    }

                                    setState(() {
                                      selectedLocation = value;
                                    });

                                    applyFilters();
                                  },
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: DropdownButtonFormField<String>(
                                  value: selectedContractType,
                                  isExpanded: true,
                                  dropdownColor: AppColors.surface,
                                  decoration: const InputDecoration(
                                    hintText: 'نوع همکاری',
                                    prefixIcon: Icon(Icons.work_outline),
                                  ),
                                  items: contractTypes.map((String contractType) {
                                    return DropdownMenuItem<String>(
                                      value: contractType,
                                      child: Text(contractType),
                                    );
                                  }).toList(),
                                  onChanged: (String? value) {
                                    if (value == null) {
                                      return;
                                    }

                                    setState(() {
                                      selectedContractType = value;
                                    });

                                    applyFilters();
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          'آخرین آگهی‌ها',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceSoft,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${jobs.length} فرصت',
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const Spacer(),
                        if (searchController.text.isNotEmpty ||
                            selectedLocation != 'همه' ||
                            selectedContractType != 'همه')
                          TextButton(
                            onPressed: () {
                              searchController.clear();
                              setState(() {
                                selectedLocation = 'همه';
                                selectedContractType = 'همه';
                              });
                              applyFilters();
                            },
                            child: const Text('حذف فیلترها'),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: isLoading
                          ? const Center(
                              child: CircularProgressIndicator(),
                            )
                          : jobs.isEmpty
                              ? Center(
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(24),
                                    decoration: BoxDecoration(
                                      color: AppColors.surface,
                                      borderRadius: BorderRadius.circular(18),
                                      border: Border.all(
                                        color: AppColors.border,
                                      ),
                                    ),
                                    child: const Text(
                                      'فرصت شغلی‌ای پیدا نشد',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: jobs.length,
                                  itemBuilder: (context, index) {
                                    return JobCard(
                                      job: jobs[index],
                                      onTap: () {
                                        Navigator.pushNamed(
                                          context,
                                          AppRoutes.jobDetail,
                                          arguments: jobs[index].id,
                                        );
                                      },
                                    );
                                  },
                                ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
