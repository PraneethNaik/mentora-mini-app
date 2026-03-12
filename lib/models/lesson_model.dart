import 'session_model.dart';

class LessonModel {
  final String title;
  final List<SessionModel> sessions;

  LessonModel({required this.title, required this.sessions});
}
