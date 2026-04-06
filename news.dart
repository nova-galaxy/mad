import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NewsListPage(),
    );
  }
}

// Sample Data
List<Map<String, String>> newsData = [
  {
    "title": "Flutter 3 Released",
    "description": "Flutter 3 comes with amazing new features and improvements."
  },
  {
    "title": "AI is Growing Fast",
    "description": "Artificial Intelligence is transforming industries worldwide."
  },
  {
    "title": "SpaceX Launch Success",
    "description": "SpaceX successfully launched its latest rocket into orbit."
  }
];


// 📄 Page 1: News List
class NewsListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("News Headlines"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: newsData.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(newsData[index]["title"]!),
            trailing: Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => NewsDetailPage(
                    title: newsData[index]["title"]!,
                    description: newsData[index]["description"]!,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}


// 📄 Page 2: News Detail
class NewsDetailPage extends StatelessWidget {
  final String title;
  final String description;

  NewsDetailPage({required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("News Detail"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              description,
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}