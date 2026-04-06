import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DrawPage(),
    );
  }
}

class DrawPage extends StatefulWidget {
  @override
  _DrawPageState createState() => _DrawPageState();
}

class _DrawPageState extends State<DrawPage> {
  String selectedShape = "Circle";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Draw Shapes"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(height: 20),

          // Dropdown to select shape
          DropdownButton<String>(
            value: selectedShape,
            items: ["Circle", "Rectangle"].map((shape) {
              return DropdownMenuItem(
                value: shape,
                child: Text(shape),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                selectedShape = value!;
              });
            },
          ),

          SizedBox(height: 20),

          // Drawing area
          Expanded(
            child: CustomPaint(
              painter: ShapePainter(selectedShape),
              child: Container(),
            ),
          ),
        ],
      ),
    );
  }
}

class ShapePainter extends CustomPainter {
  String shape;

  ShapePainter(this.shape);

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.fill;

    if (shape == "Circle") {
      canvas.drawCircle(
        Offset(size.width / 2, size.height / 2),
        80,
        paint,
      );
    } else if (shape == "Rectangle") {
      canvas.drawRect(
        Rect.fromCenter(
          center: Offset(size.width / 2, size.height / 2),
          width: 150,
          height: 100,
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}