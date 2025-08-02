import 'package:cades_flutter_template/controller/candidate/candidate_profile_controller.dart';
import 'package:cades_flutter_template/controller/user/user_signin_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_utils/src/get_utils/get_utils.dart';

class CreateProfileForm extends StatelessWidget {
  CreateProfileForm({super.key});

  final UserSigninController userSigninController = Get.put(UserSigninController());
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final roleController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final locationController = TextEditingController();
  final experienceController = TextEditingController();
  final skillsController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CandidateProfileController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Your Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () {
              userSigninController.logout();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(nameController, 'Full Name'),
              _buildTextField(roleController, 'Job Role'),
              _buildTextField(emailController, 'Email', isEmail: true),
              _buildTextField(phoneController, 'Phone', isPhone: true),
              _buildTextField(locationController, 'Location'),
              _buildTextField(experienceController, 'Experience'),
              _buildTextField(skillsController, 'Skills'),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Map<String, dynamic> data = {
                      'name': nameController.text.trim(),
                      'role': roleController.text.trim(),
                      'email': emailController.text.trim(),
                      'phone': phoneController.text.trim(),
                      'location': locationController.text.trim(),
                      'experience': experienceController.text.trim(),
                      'skill': skillsController.text.trim(),
                    };
                    controller.saveCandidateProfile(data);
                  } else {
                    Get.snackbar('Validation', 'Please fill all fields correctly');
                  }
                },
                child: const Text('Create Profile'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label, {
    bool isEmail = false,
    bool isPhone = false,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(labelText: label),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return '$label is required';
        }
        if (isEmail && !GetUtils.isEmail(value.trim())) {
          return 'Enter a valid email';
        }
        if (isPhone && !GetUtils.isPhoneNumber(value.trim())) {
          return 'Enter a valid phone number';
        }
        return null;
      },
    );
  }
}




// class CreateProfileForm extends StatelessWidget {
//    CreateProfileForm({super.key});
//  final UserSigninController userSigninController = Get.put(UserSigninController());
//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<CandidateProfileController>();
//     final nameController = TextEditingController();
//     final roleController = TextEditingController();
//     final emailController = TextEditingController();
//     final phoneController = TextEditingController();
//     final locationController = TextEditingController();
//     final experienceController = TextEditingController();
//     final skillsController = TextEditingController();

//     return Scaffold(
//       appBar: AppBar(title: const Text('Create Your Profile'),
//        actions: [
//           IconButton(
//             icon: const Icon(Icons.logout),
//             tooltip: 'Logout',
//             onPressed: () {
//              userSigninController.logout();
//             },
//           ),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: ListView(
//           children: [
//             TextField(
//                 controller: nameController,
//                 decoration: const InputDecoration(labelText: 'Full Name')),
//             TextField(
//                 controller: roleController,
//                 decoration: const InputDecoration(labelText: 'Job Role')),
//             TextField(
//                 controller: emailController,
//                 decoration: const InputDecoration(labelText: 'Email')),
//             TextField(
//                 controller: phoneController,
//                 decoration: const InputDecoration(labelText: 'Phone')),
//             TextField(
//                 controller: locationController,
//                 decoration: const InputDecoration(labelText: 'Location')),
//             TextField(
//                 controller: experienceController,
//                 decoration: const InputDecoration(labelText: 'Experience')),
//             TextField(
//                 controller: skillsController,
//                 decoration: const InputDecoration(labelText: 'Skills')),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 Map<String, dynamic> data = {
//                   'name': nameController.text.trim(),
//                   'role': roleController.text.trim(),
//                   'email': emailController.text.trim(),
//                   'phone': phoneController.text.trim(),
//                   'location': locationController.text.trim(),
//                   'experience': experienceController.text.trim(),
//                   'skill': skillsController.text.trim(),
//                 };
//                 controller.saveCandidateProfile(data);
//               },
//               child: const Text('Create Profile'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
