import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/book.dart';
import 'screens/home.dart';

void main() {
  runApp(const IslamicLibraryApp());
}

class IslamicLibraryApp extends StatelessWidget {
  const IslamicLibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LibraryModel()..loadLocalBooks(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Islamic Library',
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: null, // default system font
          textTheme: const TextTheme(
            bodyMedium: TextStyle(fontSize: 16.0, height: 1.5),
          ),
        ),
        home: const HomeScreen(),
        // Ensure RTL works well for Arabic
        localizationsDelegates: const [
          // Defaults are fine for MVP; Flutter handles RTL direction automatically
          DefaultWidgetsLocalizations.delegate,
          DefaultMaterialLocalizations.delegate,
          DefaultCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en'),
          Locale('ar'),
        ],
      ),
    );
  }
}