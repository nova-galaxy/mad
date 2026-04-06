import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: EventPage(),
    );
  }
}

class EventPage extends StatefulWidget {
  @override
  _EventPageState createState() => _EventPageState();
}

class _EventPageState extends State<EventPage> {
  List<Map<String, String>> events = [];

  TextEditingController titleController = TextEditingController();
  TextEditingController timeController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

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

  void addEvent() {
    if (titleController.text.isEmpty ||
        selectedDate == "Select Date") return;

    setState(() {
      events.add({
        "title": titleController.text,
        "date": selectedDate,
        "time": timeController.text,
        "location": locationController.text,
        "description": descriptionController.text,
      });

      titleController.clear();
      timeController.clear();
      locationController.clear();
      descriptionController.clear();
      selectedDate = "Select Date";
    });
  }

  void editEvent(int index) {
    titleController.text = events[index]["title"]!;
    timeController.text = events[index]["time"]!;
    locationController.text = events[index]["location"]!;
    descriptionController.text = events[index]["description"]!;
    selectedDate = events[index]["date"]!;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Edit Event"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(controller: titleController),
                ElevatedButton(
                  onPressed: pickDate,
                  child: Text(selectedDate),
                ),
                TextField(controller: timeController),
                TextField(controller: locationController),
                TextField(controller: descriptionController),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  events[index] = {
                    "title": titleController.text,
                    "date": selectedDate,
                    "time": timeController.text,
                    "location": locationController.text,
                    "description": descriptionController.text,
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

  void deleteEvent(int index) {
    setState(() {
      events.removeAt(index);
    });
  }

  void viewEvent(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(events[index]["title"]!),
          content: Text(
            "Date: ${events[index]["date"]}\n"
            "Time: ${events[index]["time"]}\n"
            "Location: ${events[index]["location"]}\n"
            "Description: ${events[index]["description"]}",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Close"),
            )
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Event Manager"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: "Event Title",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),

            ElevatedButton(
              onPressed: pickDate,
              child: Text(selectedDate),
            ),

            SizedBox(height: 10),
            TextField(
              controller: timeController,
              decoration: InputDecoration(
                labelText: "Time",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: locationController,
              decoration: InputDecoration(
                labelText: "Location",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: descriptionController,
              decoration: InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: addEvent,
              child: Text("Add Event"),
            ),

            SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: events.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(events[index]["title"]!),
                      subtitle: Text("Date: ${events[index]["date"]}"),
                      onTap: () => viewEvent(index),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit),
                            onPressed: () => editEvent(index),
                          ),
                          IconButton(
                            icon: Icon(Icons.delete),
                            onPressed: () => deleteEvent(index),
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