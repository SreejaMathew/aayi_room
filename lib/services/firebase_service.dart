import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/member.dart';
import '../models/reminder.dart';

class FirebaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<bool> emailExists(String email) async {
    final snapshot = await _db
        .collection('family_subscriptions')
        .where('email', isEqualTo: email)
        .get();
    return snapshot.docs.isNotEmpty;
  }

  // --- Members ---
  Future<void> addMember(String subscriptionId, Member member) async {
    await _db
        .collection('family_subscriptions')
        .doc(subscriptionId)
        .collection('members')
        .add(member.toMap());
  }

  Future<List<Member>> getMembers(String subscriptionId) async {
    QuerySnapshot snapshot = await _db
        .collection('family_subscriptions')
        .doc(subscriptionId)
        .collection('members')
        .get();
    return snapshot.docs
        .map(
          (doc) => Member.fromMap(doc.id, doc.data() as Map<String, dynamic>),
        )
        .toList();
  }

  // --- Reminders ---
  Future<void> addReminder(String subscriptionId, Reminder reminder) async {
    await _db
        .collection('family_subscriptions')
        .doc(subscriptionId)
        .collection('reminders')
        .add(reminder.toMap());
  }

  Future<List<Reminder>> getReminders(String subscriptionId) async {
    QuerySnapshot snapshot = await _db
        .collection('family_subscriptions')
        .doc(subscriptionId)
        .collection('reminders')
        .get();
    return snapshot.docs
        .map(
          (doc) => Reminder.fromMap(doc.id, doc.data() as Map<String, dynamic>),
        )
        .toList();
  }
}
