import 'package:cades_flutter_template/common/widgets/custom_dropdown_streambuider.dart';
import 'package:cades_flutter_template/controller/admin/experience_controller.dart';
import 'package:cades_flutter_template/controller/admin/job_role_controller.dart';
import 'package:cades_flutter_template/controller/admin/location_controlller.dart';
import 'package:cades_flutter_template/controller/admin/salary_ranges_controller.dart';
import 'package:cades_flutter_template/controller/admin/skills.controller.dart';
import 'package:cades_flutter_template/controller/recruiter/job_post_controller.dart';
import 'package:cades_flutter_template/model/admin/experience.dart';
import 'package:cades_flutter_template/model/admin/job_role.dart';
import 'package:cades_flutter_template/model/admin/location.dart';
import 'package:cades_flutter_template/model/admin/salary_ranges.dart';
import 'package:cades_flutter_template/model/admin/skills.dart';
import 'package:cades_flutter_template/model/recruiter/job_post.dart';
import 'package:cades_flutter_template/pages/recruiter/home_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class PostJobScreen extends StatelessWidget {
  PostJobScreen({super.key});

  final jobRoleController = Get.put(JobRoleController());
  final experienceController = Get.put(ExperienceController());
  final LocationController locationController = Get.put(LocationController());
  final SalaryRangeController salaryRangeController =
      Get.put(SalaryRangeController());
  final JobPostController jobPostController = Get.put(JobPostController());
  final skillsController = Get.put(SkillsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Post a Job')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Job Role Dropdown
            const Text('Job Role'),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: CommonDropdownStreamBuilder<JobRole>(
                stream: jobRoleController.jobRoleStream(),
                noDataText: 'No job roles found',
                getLabel: (job) => job.roleName ?? '',
                getValue: (job) => job.roleName,
                onChanged: (value) => jobRoleController.setSelectedRole(value),
              ),
            ),

            const SizedBox(height: 20),

            // Experience Fields
            const Text('Experience'),
            const SizedBox(height: 8),
            Row(
              children: [
                CommonDropdownStreamBuilder<Experience>(
                  stream: experienceController.experienceStream(),
                  noDataText: 'No Experience Level found',
                  getLabel: (exp) => exp.levelName ?? '',
                  getValue: (exp) => exp.levelName,
                  onChanged: (value) =>
                      experienceController.selecteExperience(value),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 70,
                  child: TextFormField(
                    controller: jobPostController.minYearsController,
                    decoration: const InputDecoration(
                      labelText: 'Min Years',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 80,
                  child: TextFormField(
                    controller: jobPostController.maxYearsController,
                    decoration: const InputDecoration(
                      labelText: 'Max Years',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Location Section
            const Text('Location'),
            const SizedBox(height: 8),
            CommonDropdownStreamBuilder<Location>(
              stream: locationController.JobPostCountrylocationStream(),
              labelText: 'Country',
              noDataText: 'No Country found',
              getLabel: (loc) => loc.country ?? '',
              getValue: (loc) => loc.country,
              onChanged: (value) => locationController.selectedCountry(value),
            ),

            const SizedBox(height: 12),
            CommonDropdownStreamBuilder<Location>(
              stream: locationController.JobPostStatelocationStream(),
              labelText: 'State',
              noDataText: 'No State found',
              getLabel: (loc) => loc.state ?? '',
              getValue: (loc) => loc.state,
              onChanged: (value) => locationController.setSelectedState(value),
            ),

            const SizedBox(height: 12),
            CommonDropdownStreamBuilder<Location>(
              stream: locationController.JobPostCitylocationStream(),
              labelText: 'City',
              noDataText: 'No City found',
              getLabel: (loc) => loc.city ?? '',
              getValue: (loc) => loc.city,
              onChanged: (value) => locationController.setSelectedCity(value),
            ),

            const SizedBox(height: 20),

            // Salary Range Section
            const Text('Salary Range'),
            const SizedBox(height: 8),
            DropdownButton<String>(
              value: salaryRangeController.selectedCurrency.value,
              onChanged: (value) {
                if (value != null) {
                  salaryRangeController.selectedCurrency.value = value;
                }
              },
              items: ['INR', 'USD'].map((currency) {
                return DropdownMenuItem(
                  value: currency,
                  child: Text(currency),
                );
              }).toList(),
            ),

            const SizedBox(height: 12),
            CommonDropdownStreamBuilder<SalaryRange>(
              stream: salaryRangeController.salaryRangeStream(),
              labelText: 'Min Salary',
              noDataText: 'No Minimum Salary found',
              getLabel: (sal) => sal.minSalary.toString(),
              getValue: (sal) => sal.minSalary,
              onChanged: (value) =>
                  salaryRangeController.selectedMinSalary(value),
            ),
            const SizedBox(height: 12),
            CommonDropdownStreamBuilder<SalaryRange>(
              stream: salaryRangeController.salaryRangeStream(),
              labelText: 'Max Salary',
              noDataText: 'No Maximum Salary found',
              getLabel: (sal) => sal.maxSalary.toString(),
              getValue: (sal) => sal.maxSalary,
              onChanged: (value) =>
                  salaryRangeController.selectedMaxSalary(value),
            ),
            const SizedBox(height: 20),

            // Skills Section
            const Text('Skills'),
            const SizedBox(height: 8),
            
            Obx(() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Skills',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      const SizedBox(height: 8),
      GestureDetector(
        onTap: () => showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Select Skills'),
            content: SizedBox(
              width: double.maxFinite,
              child: StreamBuilder<List<Skills>>(
                stream: skillsController.skillsSteam(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Text('No Skills Found');
                  }
                  final skillsList = snapshot.data!;
                  return Obx(() => ListView(
                        children: skillsList.map((skill) {
                          final skillName = skill.skillsNames ?? '';
                          return CheckboxListTile(
                            title: Text(skillName),
                            value: skillsController.selectedSkills
                                .contains(skillName),
                            onChanged: (isChecked) {
                              skillsController.toggleSkillSelection(skillName);
                            },
                          );
                        }).toList(),
                      ));
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Done'),
              ),
            ],
          ),
        ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            skillsController.selectedSkills.isEmpty
                ? 'Select Skills'
                : skillsController.selectedSkills.join(', '),
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ),
    ],
  );
}),

            const SizedBox(height: 30),

            // Submit Button
            Center(
              child: ElevatedButton(
                onPressed: () async {
                  final jobRole = jobRoleController.selectedRole.value;
                  final currency = salaryRangeController.selectedCurrency.value;
                  final experience =
                      experienceController.selecteExperience.value;
                  final city = locationController.selectedCity.value;
                  final state = locationController.selectedState.value;
                  final country = locationController.selectedCountry.value;
                  // final skill = skillsController.selecteSkill.value;
                final skill = skillsController.selectedSkills.join(', ');


                  final minYearsText =
                      jobPostController.minYearsController.text.trim();
                  final maxYearsText =
                      jobPostController.maxYearsController.text.trim();

                  final minsalary =
                      salaryRangeController.selectedMinSalary.value;
                  final maxSalary =
                      salaryRangeController.selectedMaxSalary.value;

                  final minYears = int.tryParse(minYearsText) ?? 0;
                  final maxYears = int.tryParse(maxYearsText) ?? 0;

                  if (jobRole.isEmpty ||
                      currency.isEmpty ||
                      experience.isEmpty ||
                      city.isEmpty ||
                      skill.isEmpty) {
                    Get.snackbar(
                        'Missing Fields', 'Please fill all required fields');
                    return;
                  }

                  final recruiterId = FirebaseAuth.instance.currentUser?.uid;
                  JobPost job = JobPost(
                    jobRole: jobRole,
                    experienceLevel: experience,
                    minYears: minYears,
                    maxYears: maxYears,
                    country: country,
                    state: state,
                    city: city,
                    currency: currency,
                    minSalary: minsalary,
                    maxSalary: maxSalary,
                    skill: skill,
                    recruiterId: recruiterId,
                  );

                  await jobPostController.addJobPost(job);

                  Get.snackbar('Success', 'Job posted successfully',colorText: Colors.green);
                  Get.to(() => RecruiterHomeScreen());
                },
                child: const Text('Post Job'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
