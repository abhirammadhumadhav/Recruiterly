import 'package:cades_flutter_template/model/admin/job_role.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class JobRoleController extends GetxController {
  final TextEditingController roleNameController = TextEditingController();
  final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

  RxList<JobRole> jobroles = <JobRole>[].obs;
  var selectedRole = ''.obs;
  void setSelectedRole(String value) => selectedRole.value = value;

  Stream<List<JobRole>> jobRoleStream() {
    return firebaseFirestore
        .collection('Admin')
        .doc('job_role')
        .collection('job_role')
        .snapshots()
        .map((query) => query.docs
            .map((doc) => JobRole.fromMap(doc.data(), doc.id))
            .toList());
  }

  Future<void> addJobRole() async {
    String roleName = roleNameController.text.trim();
    if (roleName.isEmpty) {
      Get.snackbar('missing field', 'Role name is required',colorText: Colors.orange);
      return;
    }
    try {
      JobRole jobRole = JobRole(roleName: roleName);
      Map<String, dynamic> jobRoleMap = jobRole.toMap();
      await firebaseFirestore
          .collection('Admin')
          .doc('job_role')
          .collection('job_role')
          .add(jobRoleMap);
      roleNameController.clear();
      Get.snackbar(
        'Success',
        'Job role added successfully',colorText: Colors.green,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Error adding job role: $e',colorText: Colors.red
      );
    }
  }

  Future<void> updateJobRole(String id, String newRoleName) async {
    try {
      await firebaseFirestore
          .collection('Admin')
          .doc('job_role')
          .collection('job_role')
          .doc(id)
          .update({'role_name': newRoleName});
      Get.snackbar('Success', 'Job role updated',colorText: Colors.green);
    } catch (e) {
      Get.snackbar('Error', 'Failed to update: $e',colorText: Colors.red);
    }
  }

  Future<void> deleteJobRole(String id) async {
    try {
      await firebaseFirestore
          .collection('Admin')
          .doc('job_role')
          .collection('job_role')
          .doc(id)
          .delete();
      Get.snackbar('Deleted', 'Job role has been removed',colorText: Colors.green);
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete: $e',colorText: Colors.red);
    }
  }
}
