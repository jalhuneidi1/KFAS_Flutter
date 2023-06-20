import 'package:flutter/material.dart';

import '../models/buildings.dart';

class LandmarkDetailsPage extends StatelessWidget {
  const LandmarkDetailsPage({super.key, required this.buildings});

  final Building buildings;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          /* leading: IconButton(onPressed: () {}, icon: icon),*/
          ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(buildings.imageUrl),
              radius: 100,
            ),
            Text(
              buildings.name,
              style: TextStyle(fontSize: 20),
            ),
            Container(
              padding: EdgeInsetsDirectional.all(20),
              child: Text(
                buildings.description,
                overflow: TextOverflow.visible,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.right,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
