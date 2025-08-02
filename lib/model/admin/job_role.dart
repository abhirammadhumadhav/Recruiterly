class JobRole {
  String? roleName;
  String? id;

  JobRole({
    this.id,
    required this.roleName
  });

  Map<String,dynamic> toMap(){
    return {
      'role_name': roleName,
    };
  }
  factory JobRole.fromMap(Map<String, dynamic> map,[String? docId]){
    return JobRole(
      id: docId,
      roleName: map['role_name']);
  }
}