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
        child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Image.network(
              "https://natureconservancy-h.assetsadobe.com/is/image/content/dam/tnc/nature/en/photos/t/n/tnc_70938803_4000x2200.jpg?crop=0%2C0%2C4000%2C2200&wid=2000&hei=1100&scl=2.0",
              height: 100,
              width: 200),
          Image.asset("assets/images/owl.jpg", height: 100, width: 200)
        ]),
      ),
    );
  }
}
