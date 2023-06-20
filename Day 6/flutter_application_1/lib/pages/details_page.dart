import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/book.dart';

class BookDetailsPage extends StatelessWidget {
  const BookDetailsPage({super.key});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Book Details'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [Image.network(book[index].ImageUrl)],
        ),
      ),
    );
  }
}
