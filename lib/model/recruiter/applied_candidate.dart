

class AppliedCandidate {
  final String id;
  final String name;
  final String role;
  final String email;
  final String phone;
  final String location;
  final String experience;
  final String skill;

  AppliedCandidate({
    required this.id,
    required this.name,
    required this.role,
    required this.email,
    required this.phone,
    required this.location,
    required this.experience,
    required this.skill
  });

  // Convert Firestore data to AppliedCandidate model
  factory AppliedCandidate.fromMap(Map<String, dynamic> map, String id) {
    return AppliedCandidate(
      id: id,
      name: map['name'] ?? '',
      role: map['role'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      location: map['location'] ?? '',
      experience: map['experience'] ?? '',
      skill: map['skill']
    );
  }

  // Convert AppliedCandidate model to Firestore-compatible map
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'role': role,
      'email': email,
      'phone': phone,
      'location': location,
      'experience': experience,
      'skill' : skill
    };
  }
}
