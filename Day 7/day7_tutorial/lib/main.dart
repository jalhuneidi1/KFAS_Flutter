import 'package:day7_tutorial/pages/secondPage.dart';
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
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  HomePage({super.key});

  // create a variable that will take the input of the user
  var firstName = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("TextField Example"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            controller: firstName,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              // enter hint text inside of textfield
              hintText: "First Name",
            ),
          ),
          ElevatedButton(
            onPressed: () {
              // must use .text function in order to print the context of the variable being used by the textEditingController
              //print(firstName.text);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return SecondPage(name: firstName.text);
                  },
                ),
              );
            },
            child: Text("Print"),
          )
        ],
      ),
    );
  }
}
