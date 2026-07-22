//import 'package:flutter/material.dart';

enum Genre { fantasy, detective, science, history, horror }

class LibraryException implements Exception {
  final String message;

  LibraryException(this.message);

  @override
  String toString() => 'LibraryException: $message';
}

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
  final List<Book> books = [];

  void addBook(Book book) {
    books.add(book);
  }

  void removeBook(Book book) {
    books.remove(book);
  }

  void showBooks() {
    if (books.isEmpty) {
      throw LibraryException('В библиотеке пока нет книг.');
    }
    print('Список книг в библиотеке:');

    for (int i = 0; i < books.length; i++) {
      final book = books[i];
      final status = book.isBorrowed ? 'Выдана' : 'В наличии';

      print('${i + 1}. ${book.title}');
      print('Автор: ${book.author}');
      print('Жанр: ${book.genre.name}');
      print('Статус: $status');
    }
  }

  void borrowBook(String title) {
    for (var book in books) {
      if (book.title.toLowerCase() == title.toLowerCase()) {
        if (book.isBorrowed) {
          throw LibraryException('Книга "${book.title}" уже выдана.');
        }
        book.isBorrowed = true;
        print('Книга "${book.title}" успешно выдана!');
        return;
      }
    }
    throw LibraryException('Книга "$title" не найдена в библиотеке.');
  }

  void returnBook(String title) {
    for (var book in books) {
      if (book.title.toLowerCase() == title.toLowerCase()) {
        if (!book.isBorrowed) {
          throw LibraryException('Книга "${book.title}" не была выдана');
        }
        book.isBorrowed = false;
        print('Книга "${book.title}" успешно возвращена!');
        return;
      }
    }
    throw LibraryException('Книга "$title" не найдена в библиотеке.');
  }
}

void main() {
  print('═══════════════════════════════════════════');
  print('ДОБРО ПОЖАЛОВАТЬ В БИБЛИОТЕКУ 📚');
  print('═══════════════════════════════════════════\n');

  final library = Library();

  // ========== Добавляем книги ==========
  print('Добавляем книги...');

  library.addBook(
    Book(title: 'Война и мир', author: 'Лев Толстой', genre: Genre.history),
  );

  library.addBook(
    Book(
      title: 'Гарри Поттер и философский камень',
      author: 'Дж. К. Роулинг',
      genre: Genre.fantasy,
    ),
  );

  library.addBook(
    Book(title: '1984', author: 'Джордж Оруэлл', genre: Genre.science),
  );

  library.addBook(
    Book(
      title: 'Шерлок Холмс',
      author: 'Артур Конан Дойл',
      genre: Genre.detective,
    ),
  );

  library.addBook(
    Book(title: 'Сияние', author: 'Стивен Кинг', genre: Genre.horror),
  );

  print('Добавлено 5 книг.\n');

  // ========== Показываем все книги ==========
  print('Показ всех книг:');
  print('─' * 50);

  try {
    library.showBooks();
  } on LibraryException catch (e) {
    print('Ошибка: ${e.message}');
  } catch (e) {
    print('Неизвестная ошибка: $e');
  }

  print('─' * 50);
  print('');

  // ========== Тест выдачи книг ==========
  print('Выдача книг:');
  print('─' * 50);

  // 1. Успешная выдача
  try {
    library.borrowBook('Война и мир');
  } on LibraryException catch (e) {
    print('Ошибка: ${e.message}');
  } catch (e) {
    print('Неизвестная ошибка: $e');
  }

  // 2. Попытка выдать уже выданную книгу
  try {
    library.borrowBook('Война и мир');
  } on LibraryException catch (e) {
    print('Ошибка: ${e.message}');
  } catch (e) {
    print('Неизвестная ошибка: $e');
  }

  // 3. Успешная выдача другой книги
  try {
    library.borrowBook('1984');
  } on LibraryException catch (e) {
    print('Ошибка: ${e.message}');
  } catch (e) {
    print('Неизвестная ошибка: $e');
  }

  // 4. Попытка выдать несуществующую книгу
  try {
    library.borrowBook('Мастер и Маргарита');
  } on LibraryException catch (e) {
    print('Ошибка: ${e.message}');
  } catch (e) {
    print('Неизвестная ошибка: $e');
  }

  print('─' * 50);
  print('');

  // ========== Обновленный список книг ==========
  print('Обновленный список книг:');
  print('─' * 50);

  try {
    library.showBooks();
  } on LibraryException catch (e) {
    print('Ошибка: ${e.message}');
  } catch (e) {
    print('Неизвестная ошибка: $e');
  }

  print('─' * 50);
  print('');

  // ========== тест возврата книг ==========
  print('Возврат книг:');
  print('─' * 50);

  // 1. Успешный возврат
  try {
    library.returnBook('Война и мир');
  } on LibraryException catch (e) {
    print('Ошибка: ${e.message}');
  } catch (e) {
    print('Неизвестная ошибка: $e');
  }

  // 2. Попытка вернуть книгу, которая не была выдана
  try {
    library.returnBook('Гарри Поттер и философский камень');
  } on LibraryException catch (e) {
    print('Ошибка: ${e.message}');
  } catch (e) {
    print('Неизвестная ошибка: $e');
  }

  // 3. Попытка вернуть несуществующую книгу
  try {
    library.returnBook('Мастер и Маргарита');
  } on LibraryException catch (e) {
    print('Ошибка: ${e.message}');
  } catch (e) {
    print('Неизвестная ошибка: $e');
  }

  print('─' * 50);
  print('');

  // ========== финальный список книг ==========
  print('финальный список книг:');
  print('─' * 50);

  try {
    library.showBooks();
  } on LibraryException catch (e) {
    print('Ошибка: ${e.message}');
  } catch (e) {
    print('Неизвестная ошибка: $e');
  }

  print('─' * 50);
  print('');

  // ========== тест удаления ==========
  print('Удаление книги:');
  print('─' * 50);

  try {
    final bookToRemove = library.books.firstWhere((b) => b.title == 'Сияние');
    library.removeBook(bookToRemove);
    print('Книга "${bookToRemove.title}" удалена.');
  } on LibraryException catch (e) {
    print('Ошибка: ${e.message}');
  } catch (e) {
    print('Неизвестная ошибка: $e');
  }

  print('─' * 50);
  print('');

  // ========== итог ==========
  print('Итоговый список книг:');
  print('─' * 50);

  try {
    library.showBooks();
  } on LibraryException catch (e) {
    print('Ошибка: ${e.message}');
  } catch (e) {
    print('Неизвестная ошибка: $e');
  }

  print('═' * 50);
  print('Программа завершена.');
}
