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
      title: 'Flutter Demo',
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
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          'العاصمة',
          style: TextStyle(fontSize: 30),
        ),
        centerTitle: true,
        leading: IconButton(icon: Icon(Icons.camera), onPressed: () {}),
        backgroundColor: Colors.transparent,
        actions: [
          Container(
            padding: EdgeInsets.only(right: 15),
            child: Icon(
              Icons.settings,
            ),
          ),
        ],
      ),
      body: ListView(
        children: <Widget>[
          SizedBox(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  child: Text(
                    '12:28',
                    style: TextStyle(fontSize: 100),
                  ),
                ),
                Container(child: Text('31')),
                Column(
                  children: [
                    Container(child: Text("باقي على الأذان")),
                  ],
                )
              ],
            ),
          ),
          SizedBox(),
        ],
      ),
    );
  }
}

/*Center(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: [
                Color.fromRGBO(44, 36, 109, 10),
                Color.fromRGBO(12, 130, 223, 70),
              ],
            ),
          ),
        ),),*/