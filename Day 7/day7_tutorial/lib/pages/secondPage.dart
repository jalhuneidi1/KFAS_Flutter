import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Second Page"),
      ),
      body: Center(
        // adding a button to go back tot he previous page in the scenario that there is no back button (original code was just center, text widgets)
        child: Column(
          children: [
            Text(name),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Go Back"),
            )
          ],
        ),
      ),
    );
  }
}
