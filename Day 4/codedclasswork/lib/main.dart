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
      home: MyWidget(),
    );
  }
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(30),
                child: Image.asset(
                  'asset/images/cat.jpg',
                  height: 100,
                  width: 150,
                ),
              ),
              Container(
                padding: EdgeInsets.only(left: 5),
                child: Text(
                  'Name: Scottish Fold Cat',
                  textAlign: TextAlign.left,
                ),
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.only(left: 30),
                child: Text(
                  'Age: 5 years old',
                ),
              ),
              Container(
                  padding: EdgeInsets.only(left: 30),
                  child: Text('Gender: Female'))
            ],
          ),
        ],
      ),
    );
  }
}
