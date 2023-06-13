import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Hello World"),
          backgroundColor: Colors.deepPurple,
          shadowColor: Color.alphaBlend(Colors.purpleAccent, Colors.black),
        ),
        body: Stack(
          children: [
            Container(color: Colors.yellow, height: 100, width: 100),
            Container(color: Colors.red, height: 75, width: 75),
            Container(color: Colors.blue, height: 50, width: 50),
            Container(color: Colors.black, height: 25, width: 25)
          ],
        ));
  }
}
