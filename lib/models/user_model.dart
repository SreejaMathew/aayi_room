class AppUser {
  final String uid;
  final String email;
  final String subscriptionId;

  AppUser({
    required this.uid,
    required this.email,
    required this.subscriptionId,
  });

  Map<String, dynamic> toMap() {
    return {'uid': uid, 'email': email, 'subscriptionId': subscriptionId};
  }

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      uid: map['uid'],
      email: map['email'],
      subscriptionId: map['subscriptionId'] ?? '',
    );
  }
}
