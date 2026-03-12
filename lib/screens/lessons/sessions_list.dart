import 'package:flutter/material.dart';
import '../../models/lesson_model.dart';
import '../../models/session_model.dart';
import 'session_detail.dart';

class SessionsList extends StatelessWidget {
  final LessonModel lesson;

  const SessionsList({super.key, required this.lesson});

  @override
  Widget build(BuildContext context) {
    final List<SessionModel> sessions = lesson.sessions;

    return Scaffold(
      appBar: AppBar(title: Text("${lesson.title} Sessions")),
      body: sessions.isEmpty
          ? const Center(
              child: Text(
                "No sessions available",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: sessions.length,
              itemBuilder: (context, index) {
                final session = sessions[index];

                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: ListTile(
                    title: Text(
                      session.title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Topic: ${session.topic}"),
                        Text("Date: ${session.date}"),
                        Text("Summary: ${session.summary}"),
                      ],
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SessionDetail(session: session),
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
