import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  @override
  _CalculatorPageState createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  TextEditingController num1Controller = TextEditingController();
  TextEditingController num2Controller = TextEditingController();

  double result = 0;

  void calculate(String operation) {
    double num1 = double.tryParse(num1Controller.text) ?? 0;
    double num2 = double.tryParse(num2Controller.text) ?? 0;

    setState(() {
      if (operation == "+") {
        result = num1 + num2;
      } else if (operation == "-") {
        result = num1 - num2;
      } else if (operation == "*") {
        result = num1 * num2;
      } else if (operation == "/") {
        if (num2 != 0) {
          result = num1 / num2;
        } else {
          result = 0;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculator"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: num1Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Number 1",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: num2Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Number 2",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            // Buttons Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => calculate("+"),
                  child: Text("+"),
                ),
                ElevatedButton(
                  onPressed: () => calculate("-"),
                  child: Text("-"),
                ),
                ElevatedButton(
                  onPressed: () => calculate("*"),
                  child: Text("*"),
                ),
                ElevatedButton(
                  onPressed: () => calculate("/"),
                  child: Text("/"),
                ),
              ],
            ),

            SizedBox(height: 20),

            Text(
              "Result: $result",
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}