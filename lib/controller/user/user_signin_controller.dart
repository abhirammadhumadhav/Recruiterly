import 'package:cades_flutter_template/common/ennum_role.dart';
import 'package:cades_flutter_template/common/authentication/auth.dart';
import 'package:cades_flutter_template/pages/admin/home_screen.dart';
import 'package:cades_flutter_template/pages/candidate/entry_screen.dart';
import 'package:cades_flutter_template/pages/recruiter/home_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
class UserSigninController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final Auth auth = Auth();
  RxBool isLoading = false.obs;
  void signIn(UserRole selectedRole) async {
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

  try {
    isLoading.value = true;

    final userCredential = await auth.signInWithEmailandPassword(
      email: email,
      password: password,
    );

    final uid = userCredential.user?.uid;
    if (uid == null) throw Exception("Invalid user UID");

    final doc = await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (!doc.exists) {
      throw Exception("User data not found.");
    }

    final actualRole = doc.data()?['role'];
    if (actualRole == null || actualRole != selectedRole.name) {
      throw Exception("Invalid role. You are not registered as ${selectedRole.name}.");
    }

    _navigateToHome(selectedRole);

  } catch (e) {
    final message = _getFriendlyErrorMessage(e.toString());
    Get.snackbar(
      'Login Failed',
      message,
      colorText: Colors.red,
      snackPosition: SnackPosition.BOTTOM,
    );
  } finally {
    isLoading.value = false;
  }
}

  Future<void> _signInAdmin(String email, String password) async {
    await auth.signInWithEmailandPassword(email: email, password: password);
  }
  Future<void> _signInCandidate(String email, String password) async {
    await auth.signInWithEmailandPassword(email: email, password: password);
  }
  void _navigateToHome(UserRole role) {
    if (role == UserRole.admin) {
      Get.offAll(() => AdminHomeScreen()); 
    } else if (role == UserRole.recruiter) {
      Get.offAll(() => RecruiterHomeScreen()); 
    } else {
      Get.offAll(() => CandidateWrapperScreen()); 
    }
  }

  String _getFriendlyErrorMessage(String error) {
    if (error.contains('user-not-found')) {
      return 'No account found with this email.';
    } else if (error.contains('wrong-password')) {
      return 'Incorrect password. Please try again.';
    } else if (error.contains('network-request-failed')) {
      return 'Network error. Check your internet connection.';
    } else if (error.contains('invalid-email')) {
      return 'The email address is not valid.';
    } else {
      return 'Something went wrong. Please try again later.';
    }
  }
  void logout() async {
  try {
    await auth.signOut(); // Firebase sign out
    emailController.clear();
    passwordController.clear();
    Get.offAllNamed('/OnboardingScreen' ); 
  } catch (e) {
    Get.snackbar(
      'Logout Failed',
      'Something went wrong while logging out.',
      colorText: Colors.white,
      backgroundColor: Colors.red,
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}

}
