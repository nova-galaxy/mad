import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: JournalPage(),
    );
  }
}

class JournalPage extends StatefulWidget {
  @override
  _JournalPageState createState() => _JournalPageState();
}

class _JournalPageState extends State<JournalPage> {
  List<String> entries = [];
  TextEditingController controller = TextEditingController();

  void addEntry() {
    if (controller.text.isEmpty) return;

    setState(() {
      entries.add(controller.text);
      controller.clear();
    });
  }

  void deleteEntry(int index) {
    setState(() {
      entries.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daily Journal"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            // ✍️ Input Field
            TextField(
              controller: controller,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: "Write your thoughts...",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 10),

            // ➕ Save Button
            ElevatedButton(
              onPressed: addEntry,
              child: Text("Save Entry"),
            ),

            SizedBox(height: 10),

            // 📜 Entries List
            Expanded(
              child: ListView.builder(
                itemCount: entries.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(entries[index]),
                      trailing: IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () => deleteEntry(index),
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