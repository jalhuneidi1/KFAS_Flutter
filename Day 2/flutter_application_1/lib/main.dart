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
      home: Scaffold(
        appBar: AppBar(
          title: Text("data"),
          backgroundColor: Colors.indigo,
        ),
        // wrapping something witht the center() widget allows for elements to be placed in the center of the page; wodget that centers it's child within itself
        body: Center(
          child: Text(
            "Hello World!",
            //textstyle changes what the textrt looks like and is placed within the text widget, using the style: tag
            style: TextStyle(
                fontSize: 40,
                color: Colors.deepPurple,
                fontWeight: FontWeight.bold),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: Icon(Icons.add),
          backgroundColor: Colors.indigo,
        ),
      ), //original const MyHomePage
    );
  }
}

/* class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        //three main properties of scaffold:
        appBar: AppBar(
      //appBar takes a widget called AppBar, which takes a set of propterties that allow the t
    //  title: Text("Hello World"),      
    ));
  }
}
 */