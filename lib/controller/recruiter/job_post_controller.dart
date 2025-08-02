import 'package:cades_flutter_template/model/recruiter/job_post.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class JobPostController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Form controllers
  final TextEditingController jobRoleController = TextEditingController();
  final TextEditingController experienceLevelController =
      TextEditingController();
  final TextEditingController minYearsController = TextEditingController();
  final TextEditingController maxYearsController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController currencyController = TextEditingController();
  final TextEditingController minSalaryController = TextEditingController();
  final TextEditingController maxSalaryController = TextEditingController();
  final TextEditingController skillController = TextEditingController();

  final RxList<JobPost> allJobs = <JobPost>[].obs;
  final RxList<JobPost> filteredJobs = <JobPost>[].obs;
  final RxString searchQuery = ''.obs;

  final box = GetStorage();
  @override
  void onInit() {
    super.onInit();
    jobPostStreamForCandidate().listen((data) {
      allJobs.value = data;
      filterJobs(); // initial filter
    });

    searchQuery.listen((_) => filterJobs());
  }

  final RxSet<String> appliedJobIds = <String>{}.obs;
  JobPostController() {
    loadAppliedJobs();
  }
  void loadAppliedJobs() {
    final saved = box.read<List>('appliedJobs')?.cast<String>() ?? [];
    appliedJobIds.addAll(saved);
  }

  void saveAppliedJobs() {
    box.write('appliedJobs', appliedJobIds.toList());
  }

  void applyToJob(String jobId) {
    appliedJobIds.add(jobId);
    appliedJobIds.refresh();
    saveAppliedJobs();
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query.toLowerCase();
  }

  void clearSearch() {
    searchQuery.value = '';
  }

  void filterJobs() {
    if (searchQuery.value.isEmpty) {
      filteredJobs.assignAll(allJobs);
    } else {
      filteredJobs.assignAll(allJobs.where((job) {
        final role = job.jobRole.toLowerCase();
        final location =
            '${job.city}, ${job.state}, ${job.country}'.toLowerCase();
        final salaryRange =
            '${job.currency}${job.minSalary} - ${job.currency}${job.maxSalary}'
                .toLowerCase();

        return role.contains(searchQuery.value) ||
            location.contains(searchQuery.value) ||
            salaryRange.contains(searchQuery.value);
      }));
    }
  }
  RxList<JobPost> jobPosts = <JobPost>[].obs;
  Future<void> addJobPost(JobPost job) async {
    try {
      await _firestore
          .collection('Recruiter')
          .doc('job_posts')
          .collection('job_posts')
          .add(job.toMap());

      clearFields();
      Get.snackbar('Success', 'Job post added successfully',colorText: Colors.green);
    } catch (e) {
      Get.snackbar('Error', 'Failed to add job post: $e',colorText: Colors.red);
    }
  }
//   Stream<List<JobPost>> jobPostStreamForRecruiter() {
//   final recruiterId = FirebaseAuth.instance.currentUser?.uid;

//   if (recruiterId == null) {
//     return const Stream.empty();
//   }

//   return _firestore
//       .collection('Recruiter')
//       .doc('job_posts')
//       .collection('job_posts')
//       .where('recruiter_id', isEqualTo: recruiterId)
//       .snapshots()
//       .map((query) => query.docs
//           .map((doc) => JobPost.fromMap(doc.data(), doc.id))
//           .toList());
// }
Stream<List<JobPost>> jobPostStreamForRecruiter() {
  final recruiterId = FirebaseAuth.instance.currentUser?.uid;

  if (recruiterId == null) return const Stream.empty();

  return _firestore
      .collection('Recruiter')
      .doc('job_posts')
      .collection('job_posts')
      .where('recruiter_id', isEqualTo: recruiterId)
      .snapshots()
      .map((query) => query.docs
          .map((doc) => JobPost.fromMap(doc.data(), doc.id))
          .toList());
}



  Stream<List<JobPost>> jobPostStreamForCandidate() {
  return _firestore
      .collection('Recruiter')
      .doc('job_posts')
      .collection('job_posts')
      .snapshots()
      .map((query) => query.docs
          .map((doc) => JobPost.fromMap(doc.data(), doc.id))
          .toList());
}

  Future<void> deleteJobPost(String jobId) async {
    try {
      await _firestore
          .collection('Recruiter')
          .doc('job_posts')
          .collection('job_posts')
          .doc(jobId)
          .delete();

      Get.snackbar('Deleted', 'Job post has been removed',colorText: Colors.green);
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete job post: $e',colorText: Colors.red);
    }
  }

  void setJobs(List<JobPost> jobs) {
    jobPosts.clear();
    jobPosts.addAll(jobs);
    update(); 
  }

  void clearFields() {
    jobRoleController.clear();
    experienceLevelController.clear();
    minYearsController.clear();
    maxYearsController.clear();
    countryController.clear();
    stateController.clear();
    cityController.clear();
    currencyController.clear();
    minSalaryController.clear();
    maxSalaryController.clear();
    skillController.clear();
  }

  @override
  void onClose() {
    jobRoleController.dispose();
    experienceLevelController.dispose();
    minYearsController.dispose();
    maxYearsController.dispose();
    countryController.dispose();
    stateController.dispose();
    cityController.dispose();
    currencyController.dispose();
    minSalaryController.dispose();
    maxSalaryController.dispose();
    skillController.dispose();
    super.onClose();
  }
}
