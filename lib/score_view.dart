import 'package:flutter/material.dart';

class ScoreView extends StatelessWidget {
  final int right;
  final int wrong;

  const ScoreView({super.key, required this.right, required this.wrong});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Score:', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text('$right', style: const TextStyle(fontSize: 60, color: Colors.green)),
            const SizedBox(height: 20),
            Text('Correct: $right', style: const TextStyle(fontSize: 18)),
            Text('Wrong: $wrong', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 30),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('BACK TO MAIN SCREEN'),
            ),
          ],
        ),
      ),
    );
  }
}
