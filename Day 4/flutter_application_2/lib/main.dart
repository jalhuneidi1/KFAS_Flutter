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
        body: Container(
            padding: EdgeInsets.all(30),
            child: Text("Jana", style: TextStyle(fontSize: 50)),
            height: 200,
            width: 200,
            color: Colors.amber));
  }
}
