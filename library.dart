import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LibraryPage(),
    );
  }
}

class LibraryPage extends StatefulWidget {
  @override
  _LibraryPageState createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  List<Map<String, String>> books = [];

  TextEditingController titleController = TextEditingController();
  TextEditingController authorController = TextEditingController();
  TextEditingController yearController = TextEditingController();

  void addBook() {
    if (titleController.text.isEmpty ||
        authorController.text.isEmpty ||
        yearController.text.isEmpty) return;

    setState(() {
      books.add({
        "title": titleController.text,
        "author": authorController.text,
        "year": yearController.text,
      });

      titleController.clear();
      authorController.clear();
      yearController.clear();
    });
  }

  void editBook(int index) {
    titleController.text = books[index]["title"]!;
    authorController.text = books[index]["author"]!;
    yearController.text = books[index]["year"]!;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Edit Book"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: titleController),
              TextField(controller: authorController),
              TextField(controller: yearController),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  books[index] = {
                    "title": titleController.text,
                    "author": authorController.text,
                    "year": yearController.text,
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

  void deleteBook(int index) {
    setState(() {
      books.removeAt(index);
    });
  }

  void viewBook(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(books[index]["title"]!),
          content: Text(
              "Author: ${books[index]["author"]}\nYear: ${books[index]["year"]}"),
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
        title: Text("Library Manager"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: "Book Title",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: authorController,
              decoration: InputDecoration(
                labelText: "Author",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: yearController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Year",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: addBook,
              child: Text("Add Book"),
            ),
            SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: books.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(books[index]["title"]!),
                      subtitle: Text(books[index]["author"]!),
                      onTap: () => viewBook(index),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit),
                            onPressed: () => editBook(index),
                          ),
                          IconButton(
                            icon: Icon(Icons.delete),
                            onPressed: () => deleteBook(index),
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