import 'package:cades_flutter_template/controller/recruiter/applied_candidate_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class AppliedCandidateScreen extends StatelessWidget {
  final String jobId;

  AppliedCandidateScreen({required this.jobId, super.key});
  final AppliedCandidateController controller =
      Get.put(AppliedCandidateController());

  @override
  Widget build(BuildContext context) {
    // Fetch candidates on build
    controller.getAppliedCandidates(jobId);

    return Scaffold(
      appBar: AppBar(title: const Text('Applied Candidates')),
      body: Obx(() {
        if (controller.appliedCandidates.isEmpty) {
          return const Center(child: Text("No candidates have applied yet."));
        }

        return ListView.builder(
          itemCount: controller.appliedCandidates.length,
          itemBuilder: (context, index) {
            final candidate = controller.appliedCandidates[index];
            return Card(
              margin: const EdgeInsets.all(8.0),
              child: ListTile(
                title: Text(candidate.name),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Email: ${candidate.email}"),
                    Text("Phone: ${candidate.phone}"),
                    Text("Experience: ${candidate.experience}"),
                    Text("Skills: ${candidate.skill}"),
                    Text('JobRole : ${candidate.role}'),
                    Text('Location : ${candidate.location}'),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
