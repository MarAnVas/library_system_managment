//import 'package:flutter/material.dart';

enum Genre { fantasy, detective, science, history, horror }

class Book {
  final String title;
  final String author;
  final Genre genre;
  bool isBorrowed = false;

  Book({required this.title, required this.author, required this.genre});
}

class Library {
  List<Book> books = [];

  void addBook(Book book) {
    books.add(book);
  }

  void showBooks() {
    if (books.isEmpty) {
      print('В библиотеке пока нет книг.');
      return;
    }
    print(' Список книг в библиотеке:');

    for (int i = 0; i < books.length; i++) {
      final book = books[i];
      final status = book.isBorrowed ? '❌ Выдана' : '✅ В наличии';

      print('${i + 1}. ${book.title}');
      print('Автор: ${book.author}');
      print('Жанр: ${book.genre.name}');
      print('Статус: $status');
    }
  }

  bool borrowBook(String title) {
    for (var book in books) {
      if (book.title.toLowerCase() == title.toLowerCase()) {
        if (book.isBorrowed) {
          print(' Книга "$title" уже выдана.');
          return false;
        }

        book.isBorrowed = true;
        print('Книга "$book.title" успешно выдана!');
        return true;
      }
    }
    print('Книга "$title" не найдена.');
    return false;
  }
}
