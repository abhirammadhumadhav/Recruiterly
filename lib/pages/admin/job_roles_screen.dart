import 'package:cades_flutter_template/common/widgets/common_text_field.dart';
import 'package:cades_flutter_template/controller/admin/job_role_controller.dart';
import 'package:cades_flutter_template/model/admin/job_role.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';

class JobRolesScreen extends StatelessWidget {
  JobRolesScreen({super.key});

  final jobRoleController = Get.put(JobRoleController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Job Roles'),
      ),
      body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // List of job roles
              Expanded(
                child: StreamBuilder<List<JobRole>>(
                    stream: jobRoleController.jobRoleStream(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      }
                      final jobroles = snapshot.data;

                      return ListView.builder(
                        itemCount:
                            jobroles!.length, // Example count for the list
                        itemBuilder: (context, index) {
                          final jobrole = jobroles[index];
                          return Card(
                            elevation: 4,
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              title: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(jobrole.roleName!),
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
                                              title:
                                                  const Text('Edit Job Role'),
                                              content: CommonTextField(
                                                controller: editingController,
                                                label: 'Role Name',
                                              ),
                                              actions: [
                                                TextButton(
                                                    onPressed: () => Get.back(),
                                                    child:
                                                        const Text('Cancel')),
                                                ElevatedButton(
                                                    onPressed: () {
                                                      final newRole =
                                                          editingController.text
                                                              .trim();
                                                      if (newRole.isNotEmpty &&
                                                          jobrole.id != null) {
                                                        jobRoleController
                                                            .updateJobRole(
                                                                jobrole.id!,
                                                                newRole);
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
                                  if (jobrole.id != null) {
                                    Get.defaultDialog(
                                        title: "Confirm Delete",
                                        middleText:
                                            "Are you sure you want to delete this role?",
                                        textCancel: "Cancel",
                                        textConfirm: "Delete",
                                        confirmTextColor: Colors.white,
                                        onConfirm: () {
                                          jobRoleController
                                              .deleteJobRole(jobrole.id!);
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
                controller: jobRoleController.roleNameController,
                label: 'Add New Job Role',
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: jobRoleController.addJobRole,
                child: const Text('Add Role'),
              ),
            ],
          )),
    );
  }
}
