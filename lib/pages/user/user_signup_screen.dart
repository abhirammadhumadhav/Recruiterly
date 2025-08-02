import 'package:cades_flutter_template/common/ennum_role.dart';
import 'package:cades_flutter_template/common/widgets/custom_text_field.dart';
import 'package:cades_flutter_template/controller/user/user_signup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
class SignUpPage extends StatelessWidget {
  final UserRole role;
  SignUpPage({Key? key, required this.role}) : super(key: key);

  final signUpController = Get.put(UserSignupController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sign Up as ${role.name.capitalizeFirst!}')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              CustomTextField(
                controller: signUpController.emailController, 
                labelText: 'Email',
                 prefixIcon: Icons.email_outlined
                 ),
              const SizedBox(height: 16),
              CustomTextField(
                controller:  signUpController.passwordController,
                 labelText: 'Password',
                  prefixIcon: Icons.password_outlined,
                  obscureText: true,
                  ),
              const SizedBox(height: 24),
              Obx(() {
                return signUpController.isLoading.value
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: () => signUpController.signUp(role),
                        child: const Text('Sign Up',style: TextStyle(color: Colors.green),),
                      );
              })
            ],
          ),
        ),
      ),
    );
  }
}
