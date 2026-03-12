import 'package:flutter/material.dart';
import 'package:mentora/screens/auth/login_screen.dart';
import 'package:mentora/screens/mentor/mentor_dashboard.dart';
import 'package:mentora/screens/parent/parent_dashboard.dart';
import 'package:mentora/screens/student/student_dashboard.dart';

void main() {
  runApp(const MentoraApp());
}

class MentoraApp extends StatelessWidget {
  const MentoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mentora',

      initialRoute: "/",

      routes: {
        "/": (context) => const LoginScreen(),
        "/parent": (context) => const ParentDashboard(),
        "/student": (context) => const StudentDashboard(),
        "/mentor": (context) => const MentorDashboard(),
      },
    );
  }
}
