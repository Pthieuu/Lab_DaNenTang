import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  int currentQuestion = 0;
  int score = 0;

  final List<Map<String, Object>> questions = [
    {
      'question': 'Loài chim cánh cụt không thể bay nhưng có thể bơi rất nhanh.',
      'answer': true,
    },
    {
      'question': 'Trái Đất là hành tinh lớn nhất trong Hệ Mặt Trời.',
      'answer': false,
    },
    {
      'question': 'Con người cần oxy để sống.',
      'answer': true,
    },
  ];

  void checkAnswer(bool userAnswer) {
    bool correctAnswer = questions[currentQuestion]['answer'] as bool;

    setState(() {
      if (userAnswer == correctAnswer) {
        score++;
      }

      if (currentQuestion < questions.length - 1) {
        currentQuestion++;
      } else {
        // Hết câu hỏi → hiển thị kết quả
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Kết quả'),
            content: Text('Bạn trả lời đúng $score / ${questions.length} câu.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  setState(() {
                    currentQuestion = 0;
                    score = 0;
                  });
                },
                child: const Text('Chơi lại'),
              ),
            ],
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFF1D1D1D),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const SizedBox(height: 30),
                Text(
                  questions[currentQuestion]['question'] as String,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                  ),
                ),
                Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () => checkAnswer(true),
                        child: const Text(
                          'Đúng',
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () => checkAnswer(false),
                        child: const Text(
                          'Sai',
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
