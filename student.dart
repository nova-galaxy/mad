import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StudentPage(),
    );
  }
}

class StudentPage extends StatefulWidget {
  @override
  _StudentPageState createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentPage> {
  List<Map<String, String>> students = [];

  TextEditingController nameController = TextEditingController();
  TextEditingController idController = TextEditingController();
  TextEditingController gradeController = TextEditingController();

  void addStudent() {
    if (nameController.text.isEmpty ||
        idController.text.isEmpty ||
        gradeController.text.isEmpty) return;

    setState(() {
      students.add({
        "name": nameController.text,
        "id": idController.text,
        "grade": gradeController.text,
      });

      nameController.clear();
      idController.clear();
      gradeController.clear();
    });
  }

  void editStudent(int index) {
    nameController.text = students[index]["name"]!;
    idController.text = students[index]["id"]!;
    gradeController.text = students[index]["grade"]!;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Edit Student"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameController),
              TextField(controller: idController),
              TextField(controller: gradeController),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  students[index] = {
                    "name": nameController.text,
                    "id": idController.text,
                    "grade": gradeController.text,
                  };
                });
                Navigator.pop(context);
              },
              child: Text("Update"),
            )
          ],
        );
      },
    );
  }

  void deleteStudent(int index) {
    setState(() {
      students.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Student Manager"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: idController,
              decoration: InputDecoration(
                labelText: "ID",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: gradeController,
              decoration: InputDecoration(
                labelText: "Grade",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: addStudent,
              child: Text("Add Student"),
            ),
            SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: students.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(students[index]["name"]!),
                      subtitle: Text(
                          "ID: ${students[index]["id"]} | Grade: ${students[index]["grade"]}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit),
                            onPressed: () => editStudent(index),
                          ),
                          IconButton(
                            icon: Icon(Icons.delete),
                            onPressed: () => deleteStudent(index),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}