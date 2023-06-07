import 'package:flutter/material.dart';

String name = "Jana AlHuneidi";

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
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.lightBlue,
          title: Text("My First Flutter App"),
        ),
        body: Center(
          child: Text(name,
              style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 20)),
        ),
        floatingActionButton: FloatingActionButton(
            onPressed: () {
              {
                print(name.toUpperCase());
              }
            },
            backgroundColor: Colors.lightBlue,
            child: Icon(Icons.add)),
      ),
    );
  }
}
