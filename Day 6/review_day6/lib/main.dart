import 'package:flutter/material.dart';
import 'package:review_day6/movie.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MoviesHomePage(),
    );
  }
}

class MoviesHomePage extends StatelessWidget {
  MoviesHomePage({super.key});

  var movie = Movie(
      title: 'Spider-Man: Into the Spider-Verse',
      rating: 8.5,
      imageURL:
          'https://upload.wikimedia.org/wikipedia/en/7/73/Spider-Man_-_Into_the_Spider-Verse_%282018%29_Theatrical_Poster.jpg');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Page'),
      ),
      body: ListView.builder(
        itemCount: 1,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Image.network(movie.imageURL),
            title: Text(movie.title),
            subtitle: Text("Rating: ${movie.rating}"),
            trailing: IconButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: context{

                },
                ),
                );
                },
              icon: Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}
