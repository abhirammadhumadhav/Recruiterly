import 'package:cades_flutter_template/model/admin/skills.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
class SkillsController  extends GetxController{


  final TextEditingController skillsNamesController = TextEditingController();
  final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

 RxList<Skills> skills = <Skills>[].obs;
//  var selecteSkill = ''.obs;
 var selectedSkills = <String>[].obs;
   void toggleSkillSelection(String skill) {
    if (selectedSkills.contains(skill)) {
      selectedSkills.remove(skill);
    } else {
      selectedSkills.add(skill);
    }
  }
// void setSelectedRole(String value) => selecteSkill.value = value;

  Stream<List<Skills>> skillsSteam(){
    return firebaseFirestore.collection('Admin').doc('skills_names').collection('skills_names').snapshots().map((query) =>
            query.docs.map((doc) => Skills.fromMap(doc.data(),doc.id)).toList());
  }

  Future<void> addSkilss() async{
    String skillsnames = skillsNamesController.text.trim();
    if(skillsnames.isEmpty){
       Get.snackbar(
        'missing field',
         'skills is required',colorText: Colors.orange
         );
         return;
    }
    try{
      Skills skills = Skills(skillsNames: skillsnames);
      Map<String,dynamic> skillsNamesMap = skills.toMap();
      await firebaseFirestore.collection('Admin').doc('skills_names').collection('skills_names').add(skillsNamesMap);
      skillsNamesController.clear();
      Get.snackbar(
        'Success',
        'skills added successfully',colorText: Colors.green
      );
    }catch(e){
       Get.snackbar(
        'Error',
        'Error adding skills: $e',colorText: Colors.red
      );

    }
  }
  Future<void> updateSkills(String id, String skillNames) async{
    try{
      await firebaseFirestore.collection('Admin').doc('skills_names').collection('skills_names').doc(id).update({'skills_names': skillNames});
       Get.snackbar('Success', 'skills updated',colorText: Colors.green);
    }catch(e){
       Get.snackbar('Error', 'Failed to update: $e',colorText: Colors.red);
    }

  }

  Future<void> deleteSkills(String id) async{
    try{
      await firebaseFirestore.collection('Admin').doc('skills_names').collection('skills_names').doc(id).delete();
       Get.snackbar('Deleted', 'skills has been removed',colorText: Colors.green);
    }catch (e) {
    Get.snackbar('Error', 'Failed to delete: $e',colorText: Colors.red);
  }

  }
}