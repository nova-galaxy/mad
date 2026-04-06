import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TimerPage(),
    );
  }
}

class TimerPage extends StatefulWidget {
  @override
  _TimerPageState createState() => _TimerPageState();
}

class _TimerPageState extends State<TimerPage> {
  Map<String, int> recipes = {
    "Rice": 600,
    "Pasta": 480,
    "Cake": 900,
    "Egg": 300,
  };

  String selectedRecipe = "Rice";

  int totalTime = 600;
  int remainingTime = 600;

  Timer? timer;

  void selectRecipe(String recipe) {
    setState(() {
      selectedRecipe = recipe;
      totalTime = recipes[recipe]!;
      remainingTime = totalTime;
      stopTimer();
    });
  }

  void startTimer() {
    timer = Timer.periodic(Duration(seconds: 1), (t) {
      if (remainingTime > 0) {
        setState(() {
          remainingTime--;
        });
      } else {
        t.cancel();
        showEndMessage();
      }
    });
  }

  void stopTimer() {
    timer?.cancel();
  }

  void resetTimer() {
    stopTimer();
    setState(() {
      remainingTime = totalTime;
    });
  }

  void showEndMessage() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Done!"),
          content: Text("Cooking Completed"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            )
          ],
        );
      },
    );
  }

  String formatTime(int seconds) {
    int min = seconds ~/ 60;
    int sec = seconds % 60;
    return "$min:${sec.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    double progress = remainingTime / totalTime;

    return Scaffold(
      appBar: AppBar(
        title: Text("Cooking Timer"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButton<String>(
              value: selectedRecipe,
              isExpanded: true,
              items: recipes.keys.map((recipe) {
                return DropdownMenuItem(
                  value: recipe,
                  child: Text(recipe),
                );
              }).toList(),
              onChanged: (value) {
                selectRecipe(value!);
              },
            ),

            SizedBox(height: 20),

            Text(
              formatTime(remainingTime),
              style: TextStyle(fontSize: 40),
            ),

            SizedBox(height: 20),

            LinearProgressIndicator(value: progress),

            SizedBox(height: 20),
=
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: startTimer,
                  child: Text("Start"),
                ),
                ElevatedButton(
                  onPressed: stopTimer,
                  child: Text("Pause"),
                ),
                ElevatedButton(
                  onPressed: resetTimer,
                  child: Text("Reset"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}