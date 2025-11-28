class Member {
  String? id; // Firestore document ID
  String name;
  String mailId;
  String phone;
  String gender;
  int age;
  String memberType; // father, mother, child, patient

  Member({
    this.id,
    required this.name,
    required this.mailId,
    required this.phone,
    required this.gender,
    required this.age,
    required this.memberType,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'mailId': mailId,
      'phone': phone,
      'gender': gender,
      'age': age,
      'memberType': memberType,
    };
  }

  factory Member.fromMap(String id, Map<String, dynamic> map) {
    return Member(
      id: id,
      name: map['name'],
      mailId: map['mailId'],
      phone: map['phone'],
      gender: map['gender'],
      age: map['age'],
      memberType: map['memberType'],
    );
  }
}
