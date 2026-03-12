import 'package:flutter/material.dart';
import '../../models/student_model.dart';
import '../../services/mock_data.dart';
import '../lessons/lessons_list.dart';

class MentorDashboard extends StatefulWidget {
  const MentorDashboard({super.key});

  @override
  State<MentorDashboard> createState() => _MentorDashboardState();
}

class _MentorDashboardState extends State<MentorDashboard> {
  List<StudentModel> mentorStudents = List.from(mockStudents);

  Widget studentCard(StudentModel student) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.school)),
        title: Text(
          student.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text("DOB: ${student.dob}"),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LessonsList()),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mentor Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacementNamed(context, "/");
            },
          ),
        ],
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "My Students",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: mentorStudents.isEmpty
                ? const Center(
                    child: Text(
                      "No students assigned yet",
                      style: TextStyle(fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    itemCount: mentorStudents.length,
                    itemBuilder: (context, index) {
                      final student = mentorStudents[index];
                      return studentCard(student);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
