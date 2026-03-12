import 'package:flutter/material.dart';
import '../../models/student_model.dart';
import '../../services/mock_data.dart';
import '../lessons/lessons_list.dart';
import 'create_student_screen.dart';

class ParentDashboard extends StatefulWidget {
  const ParentDashboard({super.key});

  @override
  State<ParentDashboard> createState() => _ParentDashboardState();
}

class _ParentDashboardState extends State<ParentDashboard> {
  List<StudentModel> students = List.from(mockStudents);

  void addStudent(StudentModel student) {
    setState(() {
      students.add(student);
    });
  }

  void openCreateStudent() async {
    final newStudent = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CreateStudentScreen()),
    );

    if (newStudent != null) {
      addStudent(newStudent);
    }
  }

  Widget studentCard(StudentModel student) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: Text(
          student.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Email: ${student.email}"),
            Text("DOB: ${student.dob}"),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Parent Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacementNamed(context, "/");
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: openCreateStudent,
        child: const Icon(Icons.add),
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
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LessonsList(),
                    ),
                  );
                },
                child: const Text("View Lessons"),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: students.isEmpty
                ? const Center(
                    child: Text(
                      "No students added yet",
                      style: TextStyle(fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    itemCount: students.length,
                    itemBuilder: (context, index) {
                      final student = students[index];
                      return studentCard(student);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
