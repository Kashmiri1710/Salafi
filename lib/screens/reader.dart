import 'package:flutter/material.dart';
import '../models/book.dart';

class ReaderScreen extends StatefulWidget {
  final Book book;
  const ReaderScreen({super.key, required this.book});

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  double _fontSize = 18;
  bool _showEnglish = true;

  @override
  Widget build(BuildContext context) {
    final b = widget.book;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(b.title),
          actions: [
            IconButton(
              tooltip: _showEnglish ? 'Hide English' : 'Show English',
              icon: Icon(_showEnglish ? Icons.translate : Icons.translate_outlined),
              onPressed: () => setState(() => _showEnglish = !_showEnglish),
            ),
            IconButton(
              tooltip: 'Increase text size',
              icon: const Icon(Icons.text_increase),
              onPressed: () => setState(() => _fontSize += 2),
            ),
            IconButton(
              tooltip: 'Decrease text size',
              icon: const Icon(Icons.text_decrease),
              onPressed: () => setState(() => _fontSize = (_fontSize - 2).clamp(14, 40)),
            ),
          ],
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: b.chapters.length,
          itemBuilder: (context, ci) {
            final c = b.chapters[ci];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                  child: Text(
                    c.title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                ...c.paragraphs.map((p) => Card(
                      elevation: 0,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Arabic (RTL)
                            Directionality(
                              textDirection: TextDirection.rtl,
                              child: Text(
                                p.ar,
                                textAlign: TextAlign.start,
                                style: TextStyle(fontSize: _fontSize + 2, height: 1.8),
                              ),
                            ),
                            if (_showEnglish && p.en.trim().isNotEmpty) const SizedBox(height: 8),
                            if (_showEnglish && p.en.trim().isNotEmpty)
                              Text(
                                p.en,
                                textAlign: TextAlign.start,
                                style: TextStyle(fontSize: _fontSize, height: 1.6),
                              ),
                          ],
                        ),
                      ),
                    )),
              ],
            );
          },
        ),
      ),
    );
  }
}