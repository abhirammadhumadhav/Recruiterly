import 'package:cades_flutter_template/common/bottom_navbar/bottom_navbar.dart';
import 'package:cades_flutter_template/controller/candidate/candidate_profile_controller.dart';
import 'package:cades_flutter_template/pages/candidate/create_profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class CandidateWrapperScreen extends StatelessWidget {
  const CandidateWrapperScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CandidateProfileController());

    return Obx(() {
      if (!controller.isProfileLoaded.value) {
        controller.checkProfileExists();
        return const Center(child: CircularProgressIndicator());
      }

      return controller.hasProfile.value
          ? const CandidateMainScreen()
          : CreateProfileForm();
    });
  }
}
