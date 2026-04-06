import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: EmployeePage(),
    );
  }
}

class EmployeePage extends StatefulWidget {
  @override
  _EmployeePageState createState() => _EmployeePageState();
}

class _EmployeePageState extends State<EmployeePage> {
  List<Map<String, String>> employees = [];

  TextEditingController nameController = TextEditingController();
  TextEditingController positionController = TextEditingController();
  TextEditingController salaryController = TextEditingController();

  void addEmployee() {
    if (nameController.text.isEmpty ||
        positionController.text.isEmpty ||
        salaryController.text.isEmpty) return;

    setState(() {
      employees.add({
        "name": nameController.text,
        "position": positionController.text,
        "salary": salaryController.text,
      });

      nameController.clear();
      positionController.clear();
      salaryController.clear();
    });
  }

  void editEmployee(int index) {
    nameController.text = employees[index]["name"]!;
    positionController.text = employees[index]["position"]!;
    salaryController.text = employees[index]["salary"]!;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Edit Employee"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameController),
              TextField(controller: positionController),
              TextField(controller: salaryController),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  employees[index] = {
                    "name": nameController.text,
                    "position": positionController.text,
                    "salary": salaryController.text,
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

  void deleteEmployee(int index) {
    setState(() {
      employees.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Employee Manager"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Employee Name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: positionController,
              decoration: InputDecoration(
                labelText: "Position",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: salaryController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Salary",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: addEmployee,
              child: Text("Add Employee"),
            ),
            SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: employees.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(employees[index]["name"]!),
                      subtitle: Text(
                          "Position: ${employees[index]["position"]}\nSalary: ₹ ${employees[index]["salary"]}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit),
                            onPressed: () => editEmployee(index),
                          ),
                          IconButton(
                            icon: Icon(Icons.delete),
                            onPressed: () => deleteEmployee(index),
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