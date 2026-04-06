import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ConverterPage(),
    );
  }
}

class ConverterPage extends StatefulWidget {
  @override
  _ConverterPageState createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  TextEditingController valueController = TextEditingController();

  String fromUnit = "Meters";
  String toUnit = "Kilometers";

  double result = 0;

  List<String> units = ["Meters", "Kilometers", "Grams", "Kilograms"];

  void convert() {
    double value = double.tryParse(valueController.text) ?? 0;

    setState(() {
      // Length conversion
      if (fromUnit == "Meters" && toUnit == "Kilometers") {
        result = value / 1000;
      } else if (fromUnit == "Kilometers" && toUnit == "Meters") {
        result = value * 1000;
      }
      // Weight conversion
      else if (fromUnit == "Grams" && toUnit == "Kilograms") {
        result = value / 1000;
      } else if (fromUnit == "Kilograms" && toUnit == "Grams") {
        result = value * 1000;
      } else {
        result = value; // same unit
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Unit Converter"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: valueController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter Value",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),

            // FROM DROPDOWN
            DropdownButton<String>(
              value: fromUnit,
              isExpanded: true,
              items: units.map((unit) {
                return DropdownMenuItem(
                  value: unit,
                  child: Text(unit),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  fromUnit = value!;
                });
              },
            ),

            SizedBox(height: 10),

            // TO DROPDOWN
            DropdownButton<String>(
              value: toUnit,
              isExpanded: true,
              items: units.map((unit) {
                return DropdownMenuItem(
                  value: unit,
                  child: Text(unit),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  toUnit = value!;
                });
              },
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: convert,
              child: Text("Convert"),
            ),

            SizedBox(height: 20),

            Text(
              "Result: $result $toUnit",
              style: TextStyle(fontSize: 20),
            )
          ],
        ),
      ),
    );
  }
}