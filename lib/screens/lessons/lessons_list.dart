import 'package:flutter/material.dart';
import '../../models/lesson_model.dart';
import '../../services/mock_data.dart';
import 'sessions_list.dart';

class LessonsList extends StatelessWidget {
  const LessonsList({super.key});

  @override
  Widget build(BuildContext context) {
    final List<LessonModel> lessons = mockLessons;

    return Scaffold(
      appBar: AppBar(title: const Text("Lessons")),
      body: lessons.isEmpty
          ? const Center(
              child: Text(
                "No lessons available",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: lessons.length,
              itemBuilder: (context, index) {
                final lesson = lessons[index];

                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.menu_book)),
                    title: Text(
                      lesson.title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SessionsList(lesson: lesson),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
