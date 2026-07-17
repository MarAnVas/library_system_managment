//import 'package:flutter/material.dart';

enum Genre { fantasy, detective, science, history, horror }

class Book {
  final String title;
  final String author;
  final int pages;
  final Genre genre;
  bool isBorrowed = false;

  Book({
    required this.title,
    required this.author,
    required this.pages,
    required this.genre,
  });
}
