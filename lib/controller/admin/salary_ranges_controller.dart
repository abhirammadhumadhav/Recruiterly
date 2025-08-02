import 'package:cades_flutter_template/model/admin/salary_ranges.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SalaryRangeController extends GetxController {
  final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
  final TextEditingController minSalaryController = TextEditingController();
  final TextEditingController maxSalaryController = TextEditingController();
  final RxString selectedCurrency = 'INR'.obs;

  RxList<SalaryRange> salaryRanges = <SalaryRange>[].obs;
  var selectedSalary = ''.obs;
  final RxInt selectedMinSalary = 0.obs;
final RxInt selectedMaxSalary = 0.obs;


void setSelectedSalary(String value) => selectedSalary.value = value;
void setSelectedMinSalary(int value) => selectedMinSalary.value = value;
void setSelectedMaxSalary(int value) => selectedMaxSalary.value = value;

  Stream<List<SalaryRange>> salaryRangeStream() {
    return firebaseFirestore
        .collection('Admin')
        .doc('salary_range')
        .collection('salary_range')
        .snapshots()
        .map((query) => query.docs
            .map((doc) => SalaryRange.fromMap(doc.data(), doc.id))
            .toList());
  }

  Future<void> addSalaryRange() async {
    final minText = minSalaryController.text.trim();
    final maxText = maxSalaryController.text.trim();
    final currency = selectedCurrency.value;
    

    if (minText.isEmpty || maxText.isEmpty) {
      Get.snackbar('Missing Field', 'Minimum and Maximum salary are required',colorText: Colors.orange);
      return;
    }

    final min = int.tryParse(minText);
    final max = int.tryParse(maxText);

    if (min == null || max == null || min > max) {
      Get.snackbar('Invalid Range', 'Please enter a valid salary range');
      return;
    }

    try {
      final salaryRange = SalaryRange(
        minSalary: min,
        maxSalary: max,
        currency: currency,
      );

      final salaryRangeMap = salaryRange.toMap();

      await firebaseFirestore
          .collection('Admin')
          .doc('salary_range')
          .collection('salary_range')
          .add(salaryRangeMap);

      clearInputs();

      Get.snackbar('Success', 'Salary range added successfully',colorText: Colors.green);
    } catch (e) {
      Get.snackbar('Error', 'Error adding salary range: $e',colorText: Colors.red);
    }
  }
  Future<void> updateSalaryRange(String id, SalaryRange updatedRange) async {
    try {
      await firebaseFirestore
          .collection('Admin')
          .doc('salary_range')
          .collection('salary_range')
          .doc(id)
          .update(updatedRange.toMap());

      Get.snackbar('Success', 'Salary range updated',colorText: Colors.green);
    } catch (e) {
      Get.snackbar('Error', 'Failed to update salary range: $e',colorText: Colors.red);
    }
  }

  Future<void> deleteSalaryRange(String id) async {
    try {
      await firebaseFirestore
          .collection('Admin')
          .doc('salary_range')
          .collection('salary_range')
          .doc(id)
          .delete();

      Get.snackbar('Deleted', 'Salary range has been removed',colorText: Colors.green);
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete salary range: $e',colorText: Colors.red);
    }
  }

  void clearInputs() {
    minSalaryController.clear();
    maxSalaryController.clear();
    selectedCurrency.value = 'INR';
  }

  @override
  void onClose() {
    minSalaryController.dispose();
    maxSalaryController.dispose();
    super.onClose();
  }
}
