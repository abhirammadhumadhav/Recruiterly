import 'package:cades_flutter_template/pages/admin/experience_screen.dart';
import 'package:cades_flutter_template/pages/admin/home_screen.dart';
import 'package:cades_flutter_template/pages/admin/job_roles_screen.dart';
import 'package:cades_flutter_template/pages/admin/location_screen.dart';
import 'package:cades_flutter_template/pages/admin/salary_screen.dart';
import 'package:cades_flutter_template/pages/admin/skills_screen.dart';
import 'package:cades_flutter_template/pages/user/user_signin_screen.dart';
import 'package:cades_flutter_template/pages/user/user_signup_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get_storage/get_storage.dart';

import './common/constants.dart';
import './pages/onboarding_screen.dart';
import './styles/theme.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
   await Firebase.initializeApp();
   await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: '/OnboardingScreen',
      getPages: [
        GetPage(name: '/OnboardingScreen', page: ()=> OnboardingScreen()),
        GetPage(name: '/SignInPage', page: ()=>SignInPage(role:Get.arguments,)),
        GetPage(name: '/SignUpPage', page: ()=>SignUpPage(role:Get.arguments ,)),
        GetPage(name: '/AdminHomeScreen', page: ()=>AdminHomeScreen()),
        GetPage(name: '/jobRoles', page: ()=>JobRolesScreen()),
        GetPage(name: '/skills', page: ()=>SkillsScreen()),
        GetPage(name: '/experience', page: ()=>ExperienceScreen()),
        GetPage(name: '/locations', page: ()=>LocationScreen()),
        GetPage(name: '/salary', page: ()=>SalaryRangesScreen()),
      ],
      debugShowCheckedModeBanner: false,
      title: appName,
      theme: theme,
      
    );
  }
}
