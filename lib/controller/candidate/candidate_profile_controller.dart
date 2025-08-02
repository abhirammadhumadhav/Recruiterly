import 'package:cades_flutter_template/model/candidate/candidate_profile.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class CandidateProfileController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController roleController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController experienceController = TextEditingController();
  final TextEditingController skillController = TextEditingController();

  RxBool isProfileLoaded = false.obs;
  RxBool hasProfile = false.obs;
  Rxn<Candidate> candidateProfile = Rxn<Candidate>();

  Future<void> checkProfileExists() async {
  final String uid = _auth.currentUser?.uid ?? '';
  if (uid.isEmpty) return;

  final doc = await _firestore
      .collection('Candidates')
      .doc('profiles')
      .collection('profiles')
      .doc(uid)
      .get();
      debugPrint('profile doc:$doc');
   
  if (doc.exists) {
    hasProfile.value = true;
    candidateProfile.value = Candidate.fromMap(doc.data()!, doc.id);
  } else {
    hasProfile.value = false;
  }

  isProfileLoaded.value = true;
}

  Future<void> saveCandidateProfile(Map<String, dynamic> data) async {
  final String uid = _auth.currentUser?.uid ?? '';
  if (uid.isEmpty) return;

  final candidate = Candidate(
    id: uid,
    name: data['name'] ?? '',
    role: data['role'] ?? '',
    email: data['email'] ?? '',
    phone: data['phone'] ?? '',
    location: data['location'] ?? '',
    experience: data['experience'] ?? '',
    skill: data['skill'] ?? '',
  );

  try {
    await _firestore
        .collection('Candidates')
        .doc('profiles')
        .collection('profiles')
        .doc(uid)
        .set(candidate.toMap());

    candidateProfile.value = candidate;
    hasProfile.value = true;
    Get.snackbar("Success", "Profile saved successfully");
  } catch (e) {
    Get.snackbar("Error", "Failed to save profile: $e");
  }
}

Stream<Candidate?> currentUserProfileStream() {
  final String uid = _auth.currentUser?.uid ?? '';
  if (uid.isEmpty) return const Stream.empty();

  return _firestore
      .collection('Candidates')
      .doc('profiles')
      .collection('profiles')
      .doc(uid)
      .snapshots()
      .map((doc) =>
          doc.exists ? Candidate.fromMap(doc.data()!, doc.id) : null);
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

