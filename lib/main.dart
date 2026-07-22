//import 'package:flutter/material.dart';

enum Genre { fantasy, detective, science, history, horror }

class Book {
  final String title;
  final String author;
  final Genre genre;
  bool isBorrowed;

  Book({
    required this.title,
    required this.author,
    required this.genre,
    this.isBorrowed = false,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['title'] as String,
      author: json['author'] as String,
      genre: Genre.values.byName(json['genre'] as String),
      isBorrowed: json['isBorrowed'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'author': author,
      'genre': genre.name,
      'isBorrowed': isBorrowed,
    };
  }
}

class Library {
  List<Book> books = [];

  void addBook(Book book) {
    books.add(book);
  }

  void removeBook(Book book) {
    books.remove(book);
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
          print('Книга "${book.title}" уже выдана.');
          return false;
        }

        book.isBorrowed = true;
        print('Книга "${book.title}" успешно выдана!');
        return true;
      }
    }
    print('Книга "$title" не найдена в библиотеке.');
    return false;
  }

  bool returnBook(String title) {
    for (var book in books) {
      if (book.title.toLowerCase() == title.toLowerCase()) {
        if (!book.isBorrowed) {
          print('Книга "${book.title}" не была выдана');
          return false;
        }
        book.isBorrowed = false;
        print('Книга "${book.title}" успешно возвращена!');
        return true;
      }
    }
    print('Книга $title не найдена в библиотеке.');
    return false;
  }
}

void main() {
  print('═══════════════════════════════════════════');
  print('📚 ДОБРО ПОЖАЛОВАТЬ В БИБЛИОТЕКУ 📚');
  print('═══════════════════════════════════════════\n');

  // создаем библиотеку
  final library = Library();

  // создаем книги
  final book1 = Book(
    title: 'Война и мир',
    author: 'Лев Толстой',
    genre: Genre.history,
  );

  final book2 = Book(
    title: 'Гарри Поттер и философский камень',
    author: 'Дж. К. Роулинг',
    genre: Genre.fantasy,
  );

  final book3 = Book(
    title: '1984',
    author: 'Джордж Оруэлл',
    genre: Genre.science,
  );

  final book4 = Book(
    title: 'Шерлок Холмс',
    author: 'Артур Конан Дойл',
    genre: Genre.detective,
  );

  final book5 = Book(
    title: 'Сияние',
    author: 'Стивен Кинг',
    genre: Genre.horror,
  );

  // добавляем книги в библиотеку
  print('➕ Добавляем книги в библиотеку...');
  library.addBook(book1);
  library.addBook(book2);
  library.addBook(book3);
  library.addBook(book4);
  library.addBook(book5);
  print('✅ Добавлено 5 книг.\n');

  // показываем все книги
  print('📋 СПИСОК ВСЕХ КНИГ:');
  print('─' * 50);
  library.showBooks();
  print('─' * 50);
  print('');

  // тест выдачи книг
  print('🔁 ТЕСТИРОВАНИЕ ВЫДАЧИ КНИГ:');
  print('─' * 50);

  // Успешная выдача
  library.borrowBook('Война и мир');

  // Попытка выдать уже выданную книгу
  library.borrowBook('Война и мир');

  // Выдача другой книги
  library.borrowBook('1984');

  // Попытка выдать несуществующую книгу
  library.borrowBook('Мастер и Маргарита');

  print('─' * 50);
  print('');

  // обновленный список
  print('📋 ОБНОВЛЕННЫЙ СПИСОК КНИГ:');
  print('─' * 50);
  library.showBooks();
  print('─' * 50);
  print('');

  // тест возврата книг
  print('🔄 ТЕСТИРОВАНИЕ ВОЗВРАТА КНИГ:');
  print('─' * 50);

  // Успешный возврат
  library.returnBook('Война и мир');

  // Попытка вернуть книгу, которая не была выдана
  library.returnBook('Гарри Поттер и философский камень');

  // Попытка вернуть несуществующую книгу
  library.returnBook('Мастер и Маргарита');

  print('─' * 50);
  print('');

  // финальный список книг
  print('📋 ФИНАЛЬНЫЙ СПИСОК КНИГ:');
  print('─' * 50);
  library.showBooks();
  print('─' * 50);
  print('');

  // работа с json
  print('💾 ТЕСТИРОВАНИЕ JSON:');
  print('─' * 50);

  // в json
  final json = book1.toJson();
  print('📤 Book → JSON:');
  print(json);
  print('');

  // тест из json
  final restoredBook = Book.fromJson(json);
  print('📥 JSON → Book:');
  print('Название: ${restoredBook.title}');
  print('Автор: ${restoredBook.author}');
  print('Жанр: ${restoredBook.genre.name}');
  print('Статус: ${restoredBook.isBorrowed ? "Выдана" : "В наличии"}');
  print('─' * 50);
  print('');

  // удаляем книгу
  print('🗑️ УДАЛЕНИЕ КНИГИ:');
  print('─' * 50);
  library.removeBook(book5);
  print('Книга "${book5.title}" удалена из библиотеки.');
  print('');

  print('📋 ИТОГОВЫЙ СПИСОК КНИГ:');
  library.showBooks();
  print('═══════════════════════════════════════════');
}
