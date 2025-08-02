import 'package:cades_flutter_template/controller/candidate/candidate_profile_controller.dart';
import 'package:cades_flutter_template/controller/recruiter/applied_candidate_controller.dart';
import 'package:cades_flutter_template/controller/user/user_signin_controller.dart';
import 'package:cades_flutter_template/model/recruiter/job_post.dart';
import 'package:flutter/material.dart';
import 'package:cades_flutter_template/controller/recruiter/job_post_controller.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get_storage/get_storage.dart';

class CandidateHomeScreen extends StatelessWidget {
  final JobPostController controller = Get.put(JobPostController());
  final AppliedCandidateController appliedCandidateController =
      Get.put(AppliedCandidateController());
  final CandidateProfileController candidateprofileController =
      Get.find<CandidateProfileController>();

  CandidateHomeScreen({super.key});
  final UserSigninController userSigninController =
      Get.put(UserSigninController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Jobs'),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              tooltip: 'Logout',
              onPressed: () {
                userSigninController.logout();
              },
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // 🔍 Search Bar
              TextField(
                controller: TextEditingController(
                    text: controller.searchQuery.value)
                  ..selection = TextSelection.fromPosition(
                    TextPosition(offset: controller.searchQuery.value.length),
                  ),
                onChanged: controller.updateSearchQuery,
                decoration: InputDecoration(
                  hintText: 'Search by role, location, or salary...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: Obx(() => controller.searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: controller.clearSearch,
                        )
                      : const SizedBox.shrink()),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 16),

              Expanded(
                child: StreamBuilder<List<JobPost>>(
                  stream: controller.jobPostStreamForCandidate(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    }

                    final jobs = snapshot.data ?? [];
                    controller.setJobs(
                        jobs); // Save to controller to enable filtering

                    final candidate =
                        candidateprofileController.candidateProfile.value;
                    final userId = candidate?.id;
                    final box = GetStorage();
                    return Obx(() {
                      final filtered = controller.filteredJobs;

                      if (filtered.isEmpty) {
                        return const Center(child: Text("No job posts found."));
                      }

                      return ListView.builder(
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final job = filtered[index];
                          // final isApplied = box.read('${userId}_applied_${job.id}') ?? false; // assuming jobId is the identifier
                          final storageKey = '${userId}_applied_${job.id}';
                          final isApplied = box.read(storageKey) ?? false;

                          return Card(
                            elevation: 4,
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              leading: const Icon(Icons.work_outline),
                              title: Text(job.jobRole),
                              subtitle: Text(
                                'Salary: ${job.currency}${job.minSalary} - ${job.currency}${job.maxSalary}\n'
                                'Location: ${job.country}\n${job.state}, ${job.city}\n'
                                'Skills: ${job.skill}',
                              ),
                              trailing: IntrinsicHeight(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Text(
                                        'Exp: ${job.experienceLevel} ${job.minYears} - ${job.maxYears}'),
                                    Expanded(
                                      child: TextButton(
                                        onPressed: isApplied
                                            ? null
                                            : () async {
                                                final candidate = Get.find<
                                                        CandidateProfileController>()
                                                    .candidateProfile
                                                    .value;
                                                if (candidate != null) {
                                                  Get.find<
                                                          AppliedCandidateController>()
                                                      .saveAppliedCandidateProfile(
                                                          job.id!, candidate);
                                                }
                                                controller.applyToJob(
                                                    job.id.toString());

                                                final userId = candidate!.id;
                                                final storageKey =
                                                    '${userId}_applied_${job.id}';
                                                box.write(storageKey, true);

                                                // Optional: refresh UI
                                                controller.update();
                                              },
                                        child: Text(
                                          isApplied ? 'Applied' : 'Apply',
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    });
                  },
                ),
              ),
            ],
          ),
        ));
  }
}
