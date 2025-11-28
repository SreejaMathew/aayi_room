class Reminder {
  String? id; // Firestore document ID
  String task;
  String description;
  String time; // e.g., "08:30 AM"
  List<String> days; // ["sun","mon","tue"...]
  List<String> assignedMembers; // list of member IDs

  Reminder({
    this.id,
    required this.task,
    required this.description,
    required this.time,
    required this.days,
    required this.assignedMembers,
  });

  Map<String, dynamic> toMap() {
    return {
      'task': task,
      'description': description,
      'time': time,
      'days': days,
      'assignedMembers': assignedMembers,
    };
  }

  factory Reminder.fromMap(String id, Map<String, dynamic> map) {
    return Reminder(
      id: id,
      task: map['task'],
      description: map['description'],
      time: map['time'],
      days: List<String>.from(map['days']),
      assignedMembers: List<String>.from(map['assignedMembers']),
    );
  }
}
