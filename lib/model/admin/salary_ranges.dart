class SalaryRange {
  String? id;
  int? minSalary;
  int? maxSalary;
  String currency;

  SalaryRange({
    this.id,
     this.minSalary,
     this.maxSalary,
    required this.currency,
  });

  Map<String, dynamic> toMap() {
    return {
      'min_salary': minSalary,
      'max_salary': maxSalary,
      'currency': currency,
    };
  }

  factory SalaryRange.fromMap(Map<String, dynamic> map, [String? docId]) {
    return SalaryRange(
      id: docId,
      minSalary: map['min_salary'],
      maxSalary: map['max_salary'],
      currency: map['currency'],
    );
  }
}
