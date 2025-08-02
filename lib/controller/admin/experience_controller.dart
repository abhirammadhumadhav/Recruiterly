import 'package:cades_flutter_template/model/admin/experience.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class ExperienceController extends GetxController {
  final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

  final TextEditingController levelNameController = TextEditingController();
  final TextEditingController minYearsController = TextEditingController();
  final TextEditingController maxYearsController = TextEditingController();

  RxList<Experience> experiences = <Experience>[].obs;
  var selecteExperience = ''.obs;
void setSelectedRole(String value) => selecteExperience.value = value;

  Stream<List<Experience>> experienceStream() {
    return firebaseFirestore
        .collection('Admin')
        .doc('experience')
        .collection('experience')
        .snapshots()
        .map((query) => query.docs
            .map((doc) => Experience.fromMap(doc.data(), doc.id))
            .toList());
  }

  Future<void> addExperience() async {
    String levelName = levelNameController.text.trim();
    String minYears = minYearsController.text.trim();
    String maxYears = maxYearsController.text.trim();

    if (levelName.isEmpty) {
      Get.snackbar('Missing field', 'Level name is required',colorText: Colors.orange);
      return;
    }

    try {
      Experience experience = Experience(
        levelName: levelName,
        minYears: minYears.isNotEmpty ? minYears : null,
        maxYears: maxYears.isNotEmpty ? maxYears : null,
      );

      await firebaseFirestore
          .collection('Admin')
          .doc('experience')
          .collection('experience')
          .add(experience.toMap());

      // Clear all fields
      levelNameController.clear();
      minYearsController.clear();
      maxYearsController.clear();

      Get.snackbar('Success', 'Experience added successfully',colorText: Colors.green);
    } catch (e) {
      Get.snackbar('Error', 'Failed to add experience: $e',colorText: Colors.red);
    }
  }

  Future<void> updateExperience(String id, Experience updatedData) async {
    try {
      await firebaseFirestore
          .collection('Admin')
          .doc('experience')
          .collection('experience')
          .doc(id)
          .update(updatedData.toMap());

      Get.snackbar('Success', 'Experience updated successfully',colorText: Colors.green);
    } catch (e) {
      Get.snackbar('Error', 'Failed to update experience: $e',colorText: Colors.red);
    }
  }

  Future<void> deleteExperience(String id) async {
    try {
      await firebaseFirestore
          .collection('Admin')
          .doc('experience')
          .collection('experience')
          .doc(id)
          .delete();

      Get.snackbar('Deleted', 'Experience deleted successfully',colorText: Colors.green);
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete experience: $e',colorText: Colors.red);
    }
  }
}
