import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TicketPage(),
    );
  }
}

class TicketPage extends StatefulWidget {
  @override
  _TicketPageState createState() => _TicketPageState();
}

class _TicketPageState extends State<TicketPage> {
  List<Map<String, String>> tickets = [];

  TextEditingController nameController = TextEditingController();
  String selectedDate = "Select Date";

  Future<void> pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        selectedDate =
            "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  void addTicket() {
    if (nameController.text.isEmpty || selectedDate == "Select Date") return;

    setState(() {
      tickets.add({
        "name": nameController.text,
        "date": selectedDate,
      });

      nameController.clear();
      selectedDate = "Select Date";
    });
  }

  void editTicket(int index) {
    nameController.text = tickets[index]["name"]!;
    selectedDate = tickets[index]["date"]!;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Edit Ticket"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameController),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: pickDate,
                child: Text(selectedDate),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  tickets[index] = {
                    "name": nameController.text,
                    "date": selectedDate,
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

  void deleteTicket(int index) {
    setState(() {
      tickets.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Ticket Booking"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Passenger Name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),

            ElevatedButton(
              onPressed: pickDate,
              child: Text(selectedDate),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: addTicket,
              child: Text("Book Ticket"),
            ),

            SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: tickets.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(tickets[index]["name"]!),
                      subtitle:
                          Text("Date: ${tickets[index]["date"]}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit),
                            onPressed: () => editTicket(index),
                          ),
                          IconButton(
                            icon: Icon(Icons.delete),
                            onPressed: () => deleteTicket(index),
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