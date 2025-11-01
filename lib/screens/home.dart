import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/book.dart';
import 'reader.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lib = context.watch<LibraryModel>();
    final filtered = lib.filtered();

    return Directionality( // support mixed RTL/LTR
      textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Islamic Library'),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Search Arabic/English, author, topic…',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: (v) => lib.query = v,
              ),
            ),
            Expanded(
              child: ListView.separated(
                itemCount: filtered.length,
                separatorBuilder: (_, __) => const Divider(height: 0),
                itemBuilder: (context, i) {
                  final b = filtered[i];
                  return ListTile(
                    title: Text(b.title),
                    subtitle: Text('${b.author} • ${b.language.toUpperCase()} • ${b.tags.join(", ")}'),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => ReaderScreen(book: b)),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}