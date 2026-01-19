import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: widgetDemo());
  }
}

class widgetDemo extends StatefulWidget {
  const widgetDemo({super.key});

  @override
  State<widgetDemo> createState() => _widgetDemoState();
}

class _widgetDemoState extends State<widgetDemo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  print("button is clicked");
                },
                child: Text('Click me'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
