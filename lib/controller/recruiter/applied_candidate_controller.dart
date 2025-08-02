import 'package:cades_flutter_template/model/candidate/candidate_profile.dart';
import 'package:cades_flutter_template/model/recruiter/applied_candidate.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppliedCandidateController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController roleController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController experienceController = TextEditingController();
  final TextEditingController skillController = TextEditingController();

  Future<void> saveAppliedCandidateProfile(String jobId, Candidate candidate) async {
   final String uid = _auth.currentUser?.uid ?? '';
    if (uid.isEmpty) return;

    final appliedCandidate = AppliedCandidate(
      id: uid,
      name: candidate.name,
      role: candidate.role,
      email: candidate.email,
      phone: candidate.phone,
      location: candidate.location,
      experience: candidate.experience,
      skill: candidate.skill,
    );

  try {
    await _firestore
    .collection('Recruiter')
    .doc('Jobs')
    .collection(jobId) 
    .doc('AppliedCandidates')
    .collection('profiles')
    .doc(uid)
    .set(appliedCandidate.toMap());
    Get.snackbar("Success", "Profile saved successfully");
  } catch (e) {
    Get.snackbar("Error", "Failed to save profile: $e");
  }
}
 RxList<AppliedCandidate> appliedCandidates = <AppliedCandidate>[].obs;

  Future<void> getAppliedCandidates(String jobId) async {
    try {
      final snapshot = await _firestore
          .collection('Recruiter')
          .doc('Jobs')
          .collection(jobId)
          .doc('AppliedCandidates')
          .collection('profiles')
          .get();

      appliedCandidates.value = snapshot.docs
          .map((doc) => AppliedCandidate.fromMap(doc.data(),jobId))
          .toList();
    } catch (e) {
      print('Error fetching candidates: $e');
    }
  }

  void clearFields() {
    nameController.clear();
    roleController.clear();
    emailController.clear();
    phoneController.clear();
    locationController.clear();
    experienceController.clear();
    skillController.clear();
  }

  @override
  void onClose() {
    nameController.dispose();
    roleController.dispose();
    emailController.dispose();
    phoneController.dispose();
    locationController.dispose();
    experienceController.dispose();
    skillController.dispose();
    super.onClose();
  }
}
