import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BallPage(),
    );
  }
}

class BallPage extends StatefulWidget {
  @override
  _BallPageState createState() => _BallPageState();
}

class _BallPageState extends State<BallPage>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;

  double speed = 1;
  bool isAnimating = false;

  Color ballColor = Colors.blue;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    animation = Tween<double>(begin: 0, end: 200).animate(controller);

    controller.addListener(() {
      setState(() {});
    });

    controller.repeat(reverse: true);
    controller.stop();
  }

  void toggleAnimation() {
    setState(() {
      if (isAnimating) {
        controller.stop();
      } else {
        controller.repeat(reverse: true);
      }
      isAnimating = !isAnimating;
    });
  }

  void updateSpeed(double value) {
    setState(() {
      speed = value;
      controller.duration =
          Duration(milliseconds: (2000 / speed).toInt());
    });
  }

  void changeColor(String color) {
    setState(() {
      if (color == "Red") ballColor = Colors.red;
      if (color == "Green") ballColor = Colors.green;
      if (color == "Blue") ballColor = Colors.blue;
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double scale = 1 + (animation.value / 200);

    return Scaffold(
      appBar: AppBar(
        title: Text("Animated Ball"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(height: 20),

          Expanded(
            child: Stack(
              children: [
                Positioned(
                  left: animation.value,
                  top: 100,
                  child: Transform.scale(
                    scale: scale,
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: ballColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          ElevatedButton(
            onPressed: toggleAnimation,
            child: Text(isAnimating ? "Stop" : "Start"),
          ),

          SizedBox(height: 10),

          Slider(
            value: speed,
            min: 0.5,
            max: 3,
            divisions: 5,
            label: speed.toString(),
            onChanged: updateSpeed,
          ),

          DropdownButton<String>(
            value: ballColor == Colors.red
                ? "Red"
                : ballColor == Colors.green
                    ? "Green"
                    : "Blue",
            items: ["Red", "Green", "Blue"].map((color) {
              return DropdownMenuItem(
                value: color,
                child: Text(color),
              );
            }).toList(),
            onChanged: (value) {
              changeColor(value!);
            },
          ),

          SizedBox(height: 20),
        ],
      ),
    );
  }
}