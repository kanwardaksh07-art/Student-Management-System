import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StudentForm(),
    );
  }
}

class StudentForm extends StatelessWidget {
  const StudentForm({super.key});

  static final TextEditingController nameController =
      TextEditingController();

  static final TextEditingController rollController =
      TextEditingController();

  static final TextEditingController emailController =
      TextEditingController();

  static final TextEditingController cgpaController =
      TextEditingController();

  Future<void> insertStudent() async {
    var url = Uri.parse(
      "http://localhost/student_api/insert_student.php",
    );

    var response = await http.post(
      url,
      body: {
        "name": nameController.text,
        "roll_number": rollController.text,
        "email": emailController.text,
        "cgpa": cgpaController.text,
      },
    );

    print(response.body);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Data Intake"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Name",
              ),
            ),

            TextField(
              controller: rollController,
              decoration: const InputDecoration(
                labelText: "Roll Number",
              ),
            ),

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email",
              ),
            ),

            TextField(
              controller: cgpaController,
              decoration: const InputDecoration(
                labelText: "CGPA",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                await insertStudent();

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Student Added"),
                  ),
                );
              },
              child: const Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}