class Subscription {
  final String subscriptionId;
  final String ownerEmail;
  final String familyName;
  final List<String> members;

  Subscription({
    required this.subscriptionId,
    required this.ownerEmail,
    required this.familyName,
    required this.members,
  });

  Map<String, dynamic> toMap() {
    return {
      'subscriptionId': subscriptionId,
      'ownerEmail': ownerEmail,
      'familyName': familyName,
      'members': members,
    };
  }

  factory Subscription.fromMap(Map<String, dynamic> map) {
    return Subscription(
      subscriptionId: map['subscriptionId'],
      ownerEmail: map['ownerEmail'],
      familyName: map['familyName'],
      members: List<String>.from(map['members'] ?? []),
    );
  }
}
