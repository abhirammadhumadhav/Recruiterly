import 'package:cades_flutter_template/common/ennum_role.dart';
import 'package:cades_flutter_template/pages/user/user_signin_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// IMPORTANT:
/// This file will be replaced by ai as the entry point for the app
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text('Recruiterly'),),
      body: Center(
        child: Padding(padding: 
        const EdgeInsets.all(16),
        child: Column(
          children: [
            GestureDetector(
                onTap: (){
                  Get.to(() => SignInPage(role: UserRole.admin));
                },
              child: AbsorbPointer(
                child: TextFormField(
                  decoration:  InputDecoration(
                    labelText: 'Admin',
                      border: OutlineInputBorder(
                      borderSide: BorderSide(color: Get.theme.colorScheme.primary, width: 1.5),
                     ),
                      focusedBorder:  OutlineInputBorder(
    borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 2),
  ),
                  ),
                ),
              ),
            ),
              const SizedBox(height: 16.0),
               GestureDetector(
                onTap: (){
                  Get.to(() => SignInPage(role:UserRole.recruiter,));
                },
              child: AbsorbPointer(
                child: TextFormField(
                  decoration:  InputDecoration(
                    labelText: 'Recruiters',
                     border: OutlineInputBorder(
                      borderSide: BorderSide(color: Get.theme.colorScheme.primary, width: 1.5),
                     ),
                      focusedBorder:  OutlineInputBorder(
    borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 2),
  ),
                  ),
                ),
              ),
            ),
             const SizedBox(height: 16.0),
               GestureDetector(
                onTap: (){
                  Get.to(() => SignInPage(role:UserRole.candidate,));
                },
              child: AbsorbPointer(
                child: TextFormField(
                  decoration:  InputDecoration(
                    labelText: 'Candidates',
                     border: OutlineInputBorder(
                      borderSide: BorderSide(color: Get.theme.colorScheme.primary, width: 1.5),
                     ),
                      focusedBorder:  OutlineInputBorder(
    borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 2),
  ),
                  ),
                ),
              ),
            ),
          ],
        ),
        ),
      ),

    
    );
  }
}
