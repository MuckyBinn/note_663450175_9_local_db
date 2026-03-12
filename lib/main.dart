import 'package:flutter/material.dart';
import 'home_page.dart';

void main() {
  runApp(const NoteApp());
}

class NoteApp extends StatelessWidget {
  const NoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Notes',
      theme: ThemeData(
        fontFamily: "Roboto",
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}