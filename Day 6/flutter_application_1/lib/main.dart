import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/book.dart';
import 'package:flutter_application_1/pages/details_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BooksHomepage(),
    );
  }
}

class BooksHomepage extends StatelessWidget {
  BooksHomepage({super.key});

  // creating an instance of the object created in "Books.dart"
  /*var book1 = Book(
      bookTitle: 'The Sun is Also a Star',
      author: 'Nicole Yoon',
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGxOOm9pogebtXsNyGOMpzq-4hYE3uMDVa87K3slZNAk9RWdZDntr5-2q3zQ6I_MoT-Ek&usqp=CAU');*/

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Books"),
      ),
      body: ListView.builder(
        // will rebuild specified widget the number of times specified in itemCount
        itemBuilder: (context, index) {
          return ListTile(
            tileColor: Colors.blueGrey,
            leading: Image.network(books[index].imageUrl),
            title: Text(books[index].bookTitle),
            subtitle: Text(books[index].author),
            trailing: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return BookDetailsPage(book: books[index]);
                    },
                  ),
                );
              },
              icon: Icon(Icons.arrow_forward_ios),
            ),
          );
        }, //nameless function
        itemCount: 2,
      ),
    );
  }
}

List books = [
  Book(
      bookTitle: 'The Sun is Also a Star',
      author: 'Nicole Yoon',
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGxOOm9pogebtXsNyGOMpzq-4hYE3uMDVa87K3slZNAk9RWdZDntr5-2q3zQ6I_MoT-Ek&usqp=CAU'),
  Book(
      bookTitle: 'Just One Day',
      author: 'Gayle Forman',
      imageUrl:
          'https://pagesplotsandpints.com/wp-content/uploads/2013/11/128421151.jpg'),
  Book(
      bookTitle: 'Just One Year',
      author: 'Gayle Forman',
      imageUrl:
          'https://pagesplotsandpints.com/wp-content/uploads/2013/11/128421151.jpg'),
];


// to make part of the page scrollable, create a list view builder, then use a cocntainer (specifie wideth and height)