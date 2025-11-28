import 'package:flutter/material.dart';
import '../services/firebase_service.dart';
import '../models/member.dart';
import 'add_members.dart';

class MembersPage extends StatefulWidget {
  @override
  _MembersPageState createState() => _MembersPageState();
}

class _MembersPageState extends State<MembersPage> {
  final FirebaseService _firebaseService = FirebaseService();
  final String subscriptionId = "default_subscription"; // Hardcoded for now
  List<Member> members = [];

  @override
  void initState() {
    super.initState();
    fetchMembers();
  }

  void fetchMembers() async {
    members = await _firebaseService.getMembers(subscriptionId);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Members")),
      body: ListView.builder(
        itemCount: members.length,
        itemBuilder: (context, index) {
          var member = members[index];
          return ListTile(
            title: Text(member.name),
            subtitle: Text("${member.memberType} - ${member.mailId}"),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddMemberPage(subscriptionId: subscriptionId),
            ),
          );
          fetchMembers();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
