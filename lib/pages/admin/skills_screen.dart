import 'package:cades_flutter_template/common/widgets/common_text_field.dart';
import 'package:cades_flutter_template/controller/admin/skills.controller.dart';
import 'package:cades_flutter_template/model/admin/skills.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';

class SkillsScreen extends StatelessWidget {
  SkillsScreen({super.key});

  final skillsController = Get.put(SkillsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Skills'),
      ),
      body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // List of job roles
              Expanded(
                child: StreamBuilder<List<Skills>>(
                    stream: skillsController.skillsSteam(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      }
                      final skills = snapshot.data;

                      return ListView.builder(
                        itemCount: skills!.length, // Example count for the list
                        itemBuilder: (context, index) {
                          final skill = skills[index];
                          return Card(
                            elevation: 4,
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              title: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                      child: Text(
                                    skill.skillsNames!,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                  )),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.edit,
                                      color: Colors.blue,
                                    ),
                                    onPressed: () {
                                      showDialog(
                                          context: context,
                                          builder: (_) {
                                            final TextEditingController
                                                editingController =
                                                TextEditingController();
                                            return AlertDialog(
                                              title: const Text(
                                                'Edit Skills',
                                              ),
                                              content: TextField(
                                                controller: editingController,
                                                decoration:
                                                    const InputDecoration(
                                                  labelText: 'Skills',
                                                  border: OutlineInputBorder(),
                                                ),
                                              ),
                                              actions: [
                                                TextButton(
                                                    onPressed: () => Get.back(),
                                                    child:
                                                        const Text('Cancel')),
                                                ElevatedButton(
                                                    onPressed: () {
                                                      final newskills =
                                                          editingController.text
                                                              .trim();
                                                      if (newskills
                                                              .isNotEmpty &&
                                                          skill.id != null) {
                                                        skillsController
                                                            .updateSkills(
                                                                skill.id!,
                                                                newskills);
                                                      }
                                                      Get.back();
                                                    },
                                                    child: const Text('Save'))
                                              ],
                                            );
                                          });
                                    },
                                  ),
                                ],
                              ), // Example job role
                              trailing: IconButton(
                                icon: const Icon(Icons.delete,color: Colors.red,),
                                onPressed: () {
                                  if (skill.id != null) {
                                    Get.defaultDialog(
                                        title: "Confirm Delete",
                                        middleText:
                                            "Are you sure you want to delete this skills?",
                                        textCancel: "Cancel",
                                        textConfirm: "Delete",
                                        confirmTextColor: Colors.white,
                                        onConfirm: () {
                                          skillsController
                                              .deleteSkills(skill.id!);
                                          Get.back();
                                        });
                                  }
                                },
                              ),
                            ),
                          );
                        },
                      );
                    }),
              ),

              const SizedBox(height: 20),
              // Add Button Section
              CommonTextField(
                controller: skillsController.skillsNamesController,
                label: 'Add New Skills',
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: skillsController.addSkilss,
                child: const Text('Add skills'),
              ),
            ],
          )),
    );
  }
}
