import 'package:flutter/material.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_input.dart';
import '../../models/student_model.dart';

class CreateStudentScreen extends StatefulWidget {
  const CreateStudentScreen({super.key});

  @override
  State<CreateStudentScreen> createState() => _CreateStudentScreenState();
}

class _CreateStudentScreenState extends State<CreateStudentScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final dobController = TextEditingController();

  Future<void> pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2012),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      setState(() {
        dobController.text =
            "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      });
    }
  }

  void createStudent() {
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty ||
        dobController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please fill all fields")));
      return;
    }

    final student = StudentModel(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      dob: dobController.text.trim(),
    );

    Navigator.pop(context, student);
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    dobController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Student")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              CustomInput(controller: nameController, label: "Name / Surname"),

              const SizedBox(height: 16),

              CustomInput(
                controller: emailController,
                label: "Email",
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 16),

              CustomInput(
                controller: passwordController,
                label: "Password",
                obscureText: true,
              ),

              const SizedBox(height: 16),

              CustomInput(
                controller: dobController,
                label: "Date of Birth",
                readOnly: true,
                onTap: pickDate,
                suffixIcon: const Icon(Icons.calendar_today),
              ),

              const SizedBox(height: 24),

              CustomButton(text: "Create Student", onPressed: createStudent),
            ],
          ),
        ),
      ),
    );
  }
}
