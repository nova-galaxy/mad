import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WeatherPage(),
    );
  }
}

class WeatherPage extends StatefulWidget {
  @override
  _WeatherPageState createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage>
    with SingleTickerProviderStateMixin {
  String selectedWeather = "Sunny";

  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Widget buildWeather() {
    switch (selectedWeather) {
      case "Sunny":
        return ScaleTransition(
          scale: Tween(begin: 0.8, end: 1.2).animate(controller),
          child: Icon(Icons.wb_sunny, size: 100, color: Colors.orange),
        );

      case "Cloudy":
        return FadeTransition(
          opacity: Tween(begin: 0.5, end: 1.0).animate(controller),
          child: Icon(Icons.cloud, size: 100, color: Colors.grey),
        );

      case "Rainy":
        return SlideTransition(
          position: Tween<Offset>(
            begin: Offset(0, -0.2),
            end: Offset(0, 0.2),
          ).animate(controller),
          child: Icon(Icons.grain, size: 100, color: Colors.blue),
        );

      case "Snowy":
        return RotationTransition(
          turns: controller,
          child: Icon(Icons.ac_unit, size: 100, color: Colors.lightBlue),
        );

      default:
        return Container();
    }
  }

  void changeWeather(String weather) {
    setState(() {
      selectedWeather = weather;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Weather App"),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          buildWeather(),

          SizedBox(height: 30),

          Wrap(
            spacing: 10,
            children: [
              ElevatedButton(
                onPressed: () => changeWeather("Sunny"),
                child: Text("Sunny"),
              ),
              ElevatedButton(
                onPressed: () => changeWeather("Cloudy"),
                child: Text("Cloudy"),
              ),
              ElevatedButton(
                onPressed: () => changeWeather("Rainy"),
                child: Text("Rainy"),
              ),
              ElevatedButton(
                onPressed: () => changeWeather("Snowy"),
                child: Text("Snowy"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}