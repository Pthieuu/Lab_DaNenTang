import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MagicBallApp());
}

class MagicBallApp extends StatefulWidget {
  const MagicBallApp({Key? key}) : super(key: key);

  @override
  _MagicBallAppState createState() => _MagicBallAppState();
}

class _MagicBallAppState extends State<MagicBallApp> {
  int ballNumber = 1;
  final List<String> answers = [
    'Yes', 'No', 'Maybe', 'Ask again later', 'Definitely', 'Absolutely not'
  ];
  String currentAnswer = 'Tap the ball to get an answer!';

  void _changeBallImage() {
    setState(() {
      ballNumber = Random().nextInt(5) + 1; // 1-5
      currentAnswer = answers[Random().nextInt(answers.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.blueGrey,
        appBar: AppBar(
          backgroundColor: Colors.blueGrey[900],
          title: const Text('Magic 8 Ball'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                currentAnswer,
                style: const TextStyle(
                  fontSize: 24.0,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20.0),
              TextButton(
                onPressed: () {
                  _changeBallImage();
                },
                child: Image.asset(
                  'images/ball$ballNumber.png',
                  height: 300,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}