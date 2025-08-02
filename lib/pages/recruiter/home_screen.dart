import 'package:cades_flutter_template/controller/recruiter/job_post_controller.dart';
import 'package:cades_flutter_template/controller/user/user_signin_controller.dart';
import 'package:cades_flutter_template/model/recruiter/job_post.dart';
import 'package:cades_flutter_template/pages/recruiter/applied_candidate_screen.dart';
import 'package:cades_flutter_template/pages/recruiter/post_job_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';

class RecruiterHomeScreen extends StatelessWidget {
  final JobPostController controller = Get.put(JobPostController());

  RecruiterHomeScreen({super.key});
  final UserSigninController userSigninController =
      Get.put(UserSigninController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recruiter'),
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
        child: StreamBuilder<List<JobPost>>(
          stream: controller.jobPostStreamForRecruiter(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }

            final jobs = snapshot.data ?? [];

            if (jobs.isEmpty) {
              return const Center(child: Text("No job posts found."));
            }

            return ListView.builder(
              itemCount: jobs.length,
              itemBuilder: (context, index) {
                final job = jobs[index];
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: const Icon(Icons.work_outline),
                    title: Text(job.jobRole),
                    subtitle: Text(
                      'Salary: ${job.currency}${job.minSalary} - ${job.currency}${job.maxSalary}\nLocation: ${job.country}\n${job.state},${job.city}\nSkills: ${job.skill}',
                    ),
                    trailing: IntrinsicHeight(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                              'Exp: ${job.experienceLevel} ${job.minYears} - ${job.maxYears} '),
                          Expanded(
                            child: IconButton(
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.red,
                              ),
                              onPressed: () {
                                Get.defaultDialog(
                                  title: "Confirm Delete",
                                  middleText:
                                      "Are you sure you want to delete this job?",
                                  textCancel: "Cancel",
                                  textConfirm: "Delete",
                                  confirmTextColor: Colors.white,
                                  onConfirm: () {
                                    controller.deleteJobPost(job.id!);
                                    Get.back();
                                  },
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    onTap: () {
                      Get.to(() => AppliedCandidateScreen(
                            jobId: job.id.toString(),
                          ));
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Get.to(() => PostJobScreen());
        },
        icon: const Icon(Icons.add),
        label: const Text('Post a Job'),
      ),
    );
  }
}
