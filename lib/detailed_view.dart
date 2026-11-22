import 'package:flutter/material.dart';
import 'models/Category.dart';
import 'score_view.dart';

class DetailedView extends StatefulWidget {
  final Category cat;

  const DetailedView({super.key, required this.cat});

  @override
  State<DetailedView> createState() => _DetailedViewState();
}

class _DetailedViewState extends State<DetailedView> {
  int index = 0;
  int right = 0;
  int wrong = 0;
  bool answered = false;
  bool picked = false;

  void answer(bool choice) {
    if (answered) return;

    bool correct = widget.cat.questions[index].answer;

    setState(() {
      answered = true;
      picked = choice;
      if (choice == correct) {
        right++;
      } else {
        wrong++;
      }
    });

    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;

      if (index == widget.cat.questions.length - 1) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => ScoreView(right: right, wrong: wrong)),
        );
      } else {
        setState(() {
          index++;
          answered = false;
        });
      }
    });
  }

  Color buttonColor(bool value) {
    if (!answered) return Colors.indigo;

    bool correct = widget.cat.questions[index].answer;

    if (value == correct) return Colors.green;
    if (value == picked) return Colors.red;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    var q = widget.cat.questions[index];
    String message = '';

    if (answered) {
      if (picked == q.answer) {
        message = 'Correct!';
      } else {
        message = 'Wrong!';
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text(widget.cat.name)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(widget.cat.imageUrl, height: 220, width: 220, fit: BoxFit.cover),
            ),
            const SizedBox(height: 20),
            Text('Question ${index + 1} of ${widget.cat.questions.length}'),
            const SizedBox(height: 10),
            Text(
              q.question,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              message,
              style: TextStyle(
                fontSize: 20,
                color: picked == q.answer ? Colors.green : Colors.red,
              ),
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(child: myButton('True', true)),
                const SizedBox(width: 12),
                Expanded(child: myButton('False', false)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget myButton(String text, bool value) {
    return ElevatedButton(
      onPressed: () => answer(value),
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor(value),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.all(18),
      ),
      child: Text(text, style: const TextStyle(fontSize: 18)),
    );
  }
}
