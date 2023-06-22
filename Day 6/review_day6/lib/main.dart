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
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a blue toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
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
          );
        },
      ),
    );
  }
}
