import 'dart:math';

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
      home: DiceGame(),
    );
  }
}

class DiceGame extends StatefulWidget {
  const DiceGame({super.key});

  @override
  State<DiceGame> createState() => _DiceGameState();
}

class _DiceGameState extends State<DiceGame> {
  int changeDice1 = 1;
  int changeDice2 = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(title: Text("Dice Game")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              //set dice to center of screen
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 100,
                  // places image on screen
                  child: Column(
                    children: [
                      Text(
                        "Player 1",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                      Image.asset('assets/images/xxx$changeDice1.png'),
                    ],
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                Container(
                  height: 150,
                  width: 100,
                  child: Column(
                    children: [
                      Text(
                        "Player 2",
                        style: TextStyle(color: Colors.white),
                      ),
                      Image.asset('assets/images/xxxx$changeDice2.png')
                    ],
                  ),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  changeDice1 = Random().nextInt(6) + 1;
                  changeDice2 = Random().nextInt(6) + 1;
                });
              },
              child: Text("Throw"),
            ),
          ],
        ),
      ),
    );
  }
}
