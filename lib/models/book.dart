import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

class Book {
  final String id;
  final String title;
  final String author;
  final String language; // 'ar', 'en', 'ur', etc.
  final List<Chapter> chapters;
  final List<String> tags; // e.g., ['aqeedah','fiqh','salafi']

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.language,
    required this.chapters,
    required this.tags,
  });

  factory Book.fromJson(Map<String, dynamic> json) => Book(
        id: json['id'],
        title: json['title'],
        author: json['author'],
        language: json['language'],
        chapters: (json['chapters'] as List<dynamic>)
            .map((c) => Chapter.fromJson(c as Map<String, dynamic>))
            .toList(),
        tags: (json['tags'] as List<dynamic>).cast<String>(),
      );
}

class Chapter {
  final String title;
  final List<Paragraph> paragraphs;

  Chapter({required this.title, required this.paragraphs});

  factory Chapter.fromJson(Map<String, dynamic> json) => Chapter(
        title: json['title'],
        paragraphs: (json['paragraphs'] as List<dynamic>)
            .map((p) => Paragraph.fromJson(p as Map<String, dynamic>))
            .toList(),
      );
}

class Paragraph {
  final String ar; // Arabic
  final String en; // English translation (optional for some books)

  Paragraph({required this.ar, required this.en});

  factory Paragraph.fromJson(Map<String, dynamic> json) =>
      Paragraph(ar: json['ar'] ?? '', en: json['en'] ?? '');
}

class LibraryModel extends ChangeNotifier {
  final List<Book> _books = [];
  List<Book> get books => List.unmodifiable(_books);

  String _query = '';
  String get query => _query;
  set query(String q) {
    _query = q;
    notifyListeners();
  }

  Future<void> loadLocalBooks() async {
    // In MVP, load a bundled JSON file
    final raw = await rootBundle.loadString('assets/books/sample_ar_en.json');
    final data = jsonDecode(raw) as List<dynamic>;
    _books
      ..clear()
      ..addAll(data.map((b) => Book.fromJson(b as Map<String, dynamic>)));
    notifyListeners();
  }

  List<Book> filtered() {
    if (_query.trim().isEmpty) return books;
    final q = _query.toLowerCase();
    return books.where((b) {
      final haystack = [
        b.title,
        b.author,
        b.language,
        ...b.tags,
        ...b.chapters.expand((c) => [c.title, ...c.paragraphs.expand((p) => [p.ar, p.en])]),
      ].join(' ').toLowerCase();
      return haystack.contains(q);
    }).toList();
  }
}