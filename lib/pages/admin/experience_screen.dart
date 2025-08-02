import 'package:cades_flutter_template/common/widgets/common_text_field.dart';
import 'package:cades_flutter_template/controller/admin/experience_controller.dart';
import 'package:cades_flutter_template/model/admin/experience.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';

class ExperienceScreen extends StatelessWidget {
  ExperienceScreen({super.key});

  final experienceController = Get.put(ExperienceController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Experience Levels'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // List of experiences
            Expanded(
              child: StreamBuilder<List<Experience>>(
                stream: experienceController.experienceStream(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }

                  final experiences = snapshot.data ?? [];

                  return ListView.builder(
                    itemCount: experiences.length,
                    itemBuilder: (context, index) {
                      final experience = experiences[index];
                      return Card(
                        elevation: 4,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          title: Text(
                            experience.levelName ?? '',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            "Min Years: ${experience.minYears ?? 'N/A'} | Max Years: ${experience.maxYears ?? 'N/A'}",
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon:
                                    const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (_) {
                                      final levelNameController =
                                          TextEditingController(
                                              text: experience.levelName);
                                      final minYearsController =
                                          TextEditingController(
                                              text: experience.minYears ?? '');
                                      final maxYearsController =
                                          TextEditingController(
                                              text: experience.maxYears ?? '');

                                      return AlertDialog(
                                        title: const Text('Edit Experience'),
                                        content: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            CommonTextField(
                                              label: 'Experience Level Name',
                                              controller: levelNameController,
                                            ),
                                            const SizedBox(height: 10),
                                            CommonTextField(
                                              controller: minYearsController,
                                              label: ' Min Years (optional)',
                                            ),
                                            const SizedBox(height: 10),
                                            CommonTextField(
                                              controller: maxYearsController,
                                              label: 'Max Years (optional)',
                                            ),
                                          ],
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () => Get.back(),
                                            child: const Text('Cancel'),
                                          ),
                                          ElevatedButton(
                                            onPressed: () {
                                              if (experience.id != null &&
                                                  levelNameController.text
                                                      .trim()
                                                      .isNotEmpty) {
                                                experienceController
                                                    .updateExperience(
                                                  experience.id!,
                                                  Experience(
                                                    levelName:
                                                        levelNameController.text
                                                            .trim(),
                                                    minYears: minYearsController
                                                            .text
                                                            .trim()
                                                            .isNotEmpty
                                                        ? minYearsController
                                                            .text
                                                            .trim()
                                                        : null,
                                                    maxYears: maxYearsController
                                                            .text
                                                            .trim()
                                                            .isNotEmpty
                                                        ? maxYearsController
                                                            .text
                                                            .trim()
                                                        : null,
                                                  ),
                                                );
                                                Get.back();
                                              }
                                            },
                                            child: const Text('Save'),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                              ),
                              IconButton(
                                icon:
                                    const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  if (experience.id != null) {
                                    Get.defaultDialog(
                                      title: "Confirm Delete",
                                      middleText:
                                          "Are you sure you want to delete this experience level?",
                                      textCancel: "Cancel",
                                      textConfirm: "Delete",
                                      confirmTextColor: Colors.white,
                                      onConfirm: () {
                                        experienceController
                                            .deleteExperience(experience.id!);
                                        Get.back();
                                      },
                                    );
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            // Add Experience Form
            CommonTextField(
              controller: experienceController.levelNameController,
              label: 'Experience Level Name',
            ),
            const SizedBox(height: 10),
            CommonTextField(
              controller: experienceController.minYearsController,
              label: 'Min Years (optional)',
            ),
            const SizedBox(height: 10),
            CommonTextField(
              controller: experienceController.maxYearsController,
              label: 'Max Years (optional)',
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: experienceController.addExperience,
              child: const Text('Add Experience'),
            ),
          ],
        ),
      ),
    );
  }
}
