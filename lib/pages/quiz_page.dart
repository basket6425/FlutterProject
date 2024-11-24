import 'package:flutter/material.dart';
import '../widgets/responsive_scaffold.dart';

class QuizPage extends StatelessWidget {
  const QuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveScaffold(
      body: Center(
        child: Text(
          'Quiz',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}