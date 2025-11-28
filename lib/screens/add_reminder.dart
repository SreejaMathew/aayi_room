import 'package:flutter/material.dart';
import '../models/reminder.dart';
import '../models/member.dart';
import '../services/firebase_service.dart';

class AddReminderPage extends StatefulWidget {
  final String subscriptionId;
  AddReminderPage({required this.subscriptionId});

  @override
  _AddReminderPageState createState() => _AddReminderPageState();
}

class _AddReminderPageState extends State<AddReminderPage> {
  final FirebaseService _firebaseService = FirebaseService();
  final _formKey = GlobalKey<FormState>();

  String task = '';
  String description = '';
  String time = '';
  Map<String, bool> selectedDays = {
    'sun': false,
    'mon': false,
    'tue': false,
    'wed': false,
    'thu': false,
    'fri': false,
    'sat': false,
  };

  List<Member> members = [];
  List<String> selectedMemberIds = [];

  @override
  void initState() {
    super.initState();
    fetchMembers();
  }

  void fetchMembers() async {
    members = await _firebaseService.getMembers(widget.subscriptionId);
    setState(() {});
  }

  Future<void> pickTime() async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      final formatted = picked.format(context); // e.g. "8:30 AM"
      setState(() => time = formatted);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Reminder")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: "Task"),
                onChanged: (val) => task = val,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: "Description"),
                onChanged: (val) => description = val,
              ),

              // ---------------------- TIME PICKER ----------------------
              GestureDetector(
                onTap: pickTime,
                child: AbsorbPointer(
                  child: TextFormField(
                    decoration: InputDecoration(
                      labelText: "Select Time",
                      suffixIcon: Icon(Icons.access_time),
                    ),
                    controller: TextEditingController(text: time),
                  ),
                ),
              ),
              SizedBox(height: 10),

              Text("Days"),
              Wrap(
                spacing: 10,
                children: selectedDays.keys.map((day) {
                  return FilterChip(
                    label: Text(day.toUpperCase()),
                    selected: selectedDays[day]!,
                    onSelected: (val) {
                      setState(() => selectedDays[day] = val);
                    },
                  );
                }).toList(),
              ),
              SizedBox(height: 10),

              Text("Assign Members"),
              Wrap(
                spacing: 10,
                children: members.map((member) {
                  bool isSelected = selectedMemberIds.contains(member.id);
                  return FilterChip(
                    label: Text(member.name),
                    selected: isSelected,
                    onSelected: (val) {
                      setState(() {
                        if (val) {
                          selectedMemberIds.add(member.id!);
                        } else {
                          selectedMemberIds.remove(member.id);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () async {
                  List<String> days = selectedDays.entries
                      .where((e) => e.value)
                      .map((e) => e.key)
                      .toList();

                  if (task.isEmpty ||
                      days.isEmpty ||
                      time.isEmpty ||
                      selectedMemberIds.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Please fill all fields")),
                    );
                    return;
                  }

                  var reminder = Reminder(
                    task: task,
                    description: description,
                    time: time,
                    days: days,
                    assignedMembers: selectedMemberIds,
                  );

                  await _firebaseService.addReminder(
                    widget.subscriptionId,
                    reminder,
                  );

                  Navigator.pop(context);
                },
                child: Text("Add Reminder"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
