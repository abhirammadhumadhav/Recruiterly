class JobPost {
  String? id; // Firestore document ID
  String jobRole;
  String experienceLevel;
  int? minYears;
  int? maxYears;
  String country;
  String state;
  String city;
  String currency;
  int? minSalary;
  int? maxSalary;
  String skill;
  String? recruiterId;

  JobPost({
    this.id,
    required this.jobRole,
    required this.experienceLevel,
    this.minYears,
    this.maxYears,
    required this.country,
    required this.state,
    required this.city,
    required this.currency,
    this.minSalary,
    this.maxSalary,
    required this.skill,
    this.recruiterId,
  });

  Map<String, dynamic> toMap() {
    return {
      'job_role': jobRole,
      'experience_level': experienceLevel,
      'min_years': minYears,
      'max_years': maxYears,
      'country': country,
      'state': state,
      'city': city,
      'currency': currency,
      'min_salary': minSalary,
      'max_salary': maxSalary,
      'skill': skill,
       'recruiter_id': recruiterId,
    };
  }

  factory JobPost.fromMap(Map<String, dynamic> map, [String? docId]) {
    return JobPost(
      id: docId,
      jobRole: map['job_role'] ?? '',
      experienceLevel: map['experience_level'] ?? '',
      minYears: map['min_years'],
      maxYears: map['max_years'],
      country: map['country'] ?? '',
      state: map['state'] ?? '',
      city: map['city'] ?? '',
      currency: map['currency'] ?? '',
      minSalary: map['min_salary'],
      maxSalary: map['max_salary'],
      skill: map['skill'] ?? '',
      recruiterId: map['recruiter_id'],
    );
  }
}
