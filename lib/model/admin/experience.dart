

class Experience {
  String? levelName;
  String? minYears;
  String? maxYears;
  String? id;
  Experience({
    this.id,
    this.minYears,
    this.maxYears,
    required this.levelName
  });

  Map<String,dynamic> toMap(){
    return {
      'level_name': levelName,
      'min_years' : minYears,
      'max_years' : maxYears
    };
  }
  factory Experience.fromMap(Map<String, dynamic> map,[String? docId]){
    return Experience(
      minYears: map['min_years'],
      maxYears: map['max_years'],
      id: docId,
      levelName: map['level_name']);
  }
}