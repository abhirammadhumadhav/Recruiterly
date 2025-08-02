class Location {
  String? id;
  String? country;
  String? city;
  String? state;

  Location({
    this.id,
    required this.country,
    required this.city,
    required this.state,
  });

  Map<String, dynamic> toMap() {
    return {
      'country': country,
      'city': city,
      'state': state,
    };
  }

  factory Location.fromMap(Map<String, dynamic> map, [String? docId]) {
    return Location(
      id: docId,
      country: map['country'],
      city: map['city'],
      state: map['state'],
    );
  }
}
