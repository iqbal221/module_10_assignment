import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Greeting App")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Text(
                "Hello, World!",
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                  color: _isPressed ? Colors.red : Colors.black,
                ),
              ),
            ),

            SizedBox(height: 20),

            Center(
              child: Text(
                "Welcome to Flutter!",
                style: TextStyle(fontSize: 30),
              ),
            ),

            Center(
              child: Image.network(
                "https://img.icons8.com/color/512/flutter.png",
                height: 400,
                width: 350,
              ),
            ),

            SizedBox(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isPressed ? Colors.green : Colors.purple,
                  foregroundColor: Colors.white,
                  textStyle: TextStyle(fontSize: 20),
                ),
                onPressed: () {
                  setState(() {
                    _isPressed = true;
                  });

                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('Button Pressed')));
                },
                child: Text("Press Me"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
