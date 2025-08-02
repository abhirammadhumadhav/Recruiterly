class Skills {
  String? skillsNames;
  String? id;

  Skills({
    this.id,
    required this.skillsNames
  });

  Map<String,dynamic> toMap(){
    return {
      'skills_names': skillsNames,
    };
  }
  factory Skills.fromMap(Map<String, dynamic> map,[String? docId]){
    return Skills(
      id: docId,
      skillsNames: map['skills_names']);
  }
}