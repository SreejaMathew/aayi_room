import 'package:flutter/material.dart';
import '../models/reminder.dart';
import '../services/firebase_service.dart';
import 'add_reminder.dart';

class RemindersPage extends StatefulWidget {
  @override
  _RemindersPageState createState() => _RemindersPageState();
}

class _RemindersPageState extends State<RemindersPage> {
  final FirebaseService _firebaseService = FirebaseService();
  final String subscriptionId = "default_subscription"; // hardcoded for now
  List<Reminder> reminders = [];

  @override
  void initState() {
    super.initState();
    fetchReminders();
  }

  void fetchReminders() async {
    reminders = await _firebaseService.getReminders(subscriptionId);
    setState(() {});
  }

  String daysToString(List<String> days) {
    return days.join(", ");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Reminders")),
      body: ListView.builder(
        itemCount: reminders.length,
        itemBuilder: (context, index) {
          var reminder = reminders[index];
          return ListTile(
            title: Text(reminder.task),
            subtitle: Text(
              "${reminder.description}\nTime: ${reminder.time}\nDays: ${daysToString(reminder.days)}",
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddReminderPage(subscriptionId: subscriptionId),
            ),
          );
          fetchReminders();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
