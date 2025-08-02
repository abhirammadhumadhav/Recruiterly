import 'package:cades_flutter_template/common/ennum_role.dart';
import 'package:cades_flutter_template/common/widgets/custom_text_field.dart';
import 'package:cades_flutter_template/controller/user/user_signin_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class SignInPage extends StatelessWidget {
  final UserRole role;  // Added role parameter

  final signInController = Get.put(UserSigninController());

  SignInPage({Key? key, required this.role}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign In')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CustomTextField(controller: signInController.emailController,
            labelText: 'Email',
            prefixIcon: Icons.email_outlined,
            ),
            const SizedBox(height: 16),
            CustomTextField(
             controller: signInController.passwordController,
             labelText:'Password' ,
             prefixIcon: Icons.password_rounded,
             obscureText: true,
              ),
            const SizedBox(height: 24),
            Column(
              children: [
                Obx(() {
                  return signInController.isLoading.value
                      ? const CircularProgressIndicator()
                      : ElevatedButton(
                          onPressed: () {
                            // Call sign-in with the appropriate role
                            signInController.signIn(role);
                          },
                          child: const Text('Sign In',style: TextStyle(color: Colors.green),),
                        );
                }),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account? "),
                    GestureDetector(
                      onTap: () {
                        Get.toNamed('/SignUpPage',arguments:role);
                      },
                      child: const Text(
                        "Sign up",
                      
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}



