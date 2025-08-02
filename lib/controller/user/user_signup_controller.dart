import 'package:cades_flutter_template/common/ennum_role.dart';
import 'package:cades_flutter_template/common/authentication/auth.dart';
import 'package:cades_flutter_template/model/user/user.dart';
import 'package:cades_flutter_template/pages/admin/home_screen.dart';
import 'package:cades_flutter_template/pages/candidate/entry_screen.dart';
import 'package:cades_flutter_template/pages/recruiter/home_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class UserSignupController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final Auth auth = Auth(); // your auth service
  RxBool isLoading = false.obs;

  // Modified sign up method to accept a role
  void signUp(UserRole role) async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Missing Fields',
        'Please enter both email and password.',
       colorText: Get.theme.colorScheme.error,
        snackPosition: SnackPosition.TOP,
      );
      return;
    }

    isLoading.value = true;

    try {
      final userCredential = await auth.createUserWithEmailandPassword(
        email: email,
        password: password,
      );

      final uid = userCredential.user!.uid;

      final appUser = AppUser(uid: uid, email: email, role: role);

      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .set(appUser.toMap());

      Get.snackbar(
        'Success',
        'Account has been created successfully.',
       backgroundColor: Colors.green.shade50,
       colorText: Colors.green.shade800,
        snackPosition: SnackPosition.TOP,
      );

      if (role == UserRole.admin) {
        Get.offAll(() => AdminHomeScreen());
      } else if (role == UserRole.recruiter) {
      Get.offAll(() => RecruiterHomeScreen()); 
    }
      else {
        Get.offAll(() => CandidateWrapperScreen());
      }
    } catch (e) {
      final message = _getFriendlySignupErrorMessage(e.toString());
      Get.snackbar(
        'Sign Up Failed',
        message,
        colorText: Colors.red,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  String _getFriendlySignupErrorMessage(String error) {
    if (error.contains('email-already-in-use')) {
      return 'This email is already registered. Try signing in instead.';
    } else if (error.contains('invalid-email')) {
      return 'The email address is not valid.';
    } else if (error.contains('weak-password')) {
      return 'Password is too weak. Please choose a stronger password.';
    } else if (error.contains('network-request-failed')) {
      return 'Network error. Check your internet connection.';
    } else {
      return 'Something went wrong. Please try again later.';
    }
  }
}
