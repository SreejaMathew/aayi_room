import 'package:flutter/material.dart';
import '../models/member.dart';
import '../services/firebase_service.dart';

class AddMemberPage extends StatefulWidget {
  final String subscriptionId;
  AddMemberPage({required this.subscriptionId});

  @override
  _AddMemberPageState createState() => _AddMemberPageState();
}

class _AddMemberPageState extends State<AddMemberPage> {
  final FirebaseService _firebaseService = FirebaseService();
  final _formKey = GlobalKey<FormState>();

  String name = '';
  String mailId = '';
  String phone = '';
  String gender = '';
  String memberType = '';
  int age = 0;

  final List<String> genders = ["Male", "Female", "Other"];
  final List<String> memberTypes = ["Father", "Mother", "Child", "Patient"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Member")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: "Name"),
                onChanged: (val) => name = val,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: "Email"),
                onChanged: (val) => mailId = val,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: "Phone"),
                onChanged: (val) => phone = val,
              ),

              SizedBox(height: 16),

              /// 🔽 Gender Dropdown
              DropdownButtonFormField<String>(
                decoration: InputDecoration(labelText: "Gender"),
                value: gender.isNotEmpty ? gender : null,
                items: genders
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (val) {
                  setState(() {
                    gender = val ?? "";
                  });
                },
              ),

              SizedBox(height: 16),

              TextFormField(
                decoration: InputDecoration(labelText: "Age"),
                keyboardType: TextInputType.number,
                onChanged: (val) => age = int.tryParse(val) ?? 0,
              ),

              SizedBox(height: 16),

              /// 🔽 Member Type Dropdown
              DropdownButtonFormField<String>(
                decoration: InputDecoration(labelText: "Member Type"),
                value: memberType.isNotEmpty ? memberType : null,
                items: memberTypes
                    .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                    .toList(),
                onChanged: (val) {
                  setState(() {
                    memberType = val ?? "";
                  });
                },
              ),

              SizedBox(height: 25),

              ElevatedButton(
                onPressed: () async {
                  var member = Member(
                    name: name,
                    mailId: mailId,
                    phone: phone,
                    gender: gender,
                    age: age,
                    memberType: memberType,
                  );

                  await _firebaseService.addMember(
                    widget.subscriptionId,
                    member,
                  );

                  Navigator.pop(context);
                },
                child: Text("Add Member"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
