import 'package:flutter/material.dart';
import 'package:grade_book_pamela/screens/login_screen.dart';

void main() {
  runApp(const GradeBook());
}

class GradeBook extends StatelessWidget {
  const GradeBook({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "GradeBook",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFF1A73E8),
          brightness: Brightness.light
        ),
      ),
      home: LoginScreen(),
    );
  }
}