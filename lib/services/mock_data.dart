import '../models/lesson_model.dart';
import '../models/session_model.dart';
import '../models/student_model.dart';

List<StudentModel> mockStudents = [
  StudentModel(
    name: "Rahul Sharma",
    email: "rahul@student.com",
    dob: "12/05/2012",
  ),
  StudentModel(
    name: "Ananya Patel",
    email: "ananya@student.com",
    dob: "08/09/2013",
  ),
  StudentModel(
    name: "Arjun Reddy",
    email: "arjun@student.com",
    dob: "21/03/2011",
  ),
];

List<LessonModel> mockLessons = [
  LessonModel(
    title: "Mathematics",
    sessions: [
      SessionModel(
        title: "Session 1",
        topic: "Algebra Basics",
        date: "March 15",
        summary: "Introduction to variables, expressions, and basic algebra.",
      ),
      SessionModel(
        title: "Session 2",
        topic: "Linear Equations",
        date: "March 20",
        summary: "Understanding and solving simple linear equations.",
      ),
    ],
  ),
  LessonModel(
    title: "Physics",
    sessions: [
      SessionModel(
        title: "Session 1",
        topic: "Motion",
        date: "March 16",
        summary: "Basics of speed, distance, and time.",
      ),
      SessionModel(
        title: "Session 2",
        topic: "Force",
        date: "March 22",
        summary: "Introduction to force, mass, and acceleration.",
      ),
    ],
  ),
  LessonModel(
    title: "English",
    sessions: [
      SessionModel(
        title: "Session 1",
        topic: "Grammar Basics",
        date: "March 17",
        summary: "Parts of speech and sentence structure.",
      ),
      SessionModel(
        title: "Session 2",
        topic: "Essay Writing",
        date: "March 24",
        summary: "How to structure and write a simple essay.",
      ),
    ],
  ),
];
