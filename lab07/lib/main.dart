import 'package:flutter/material.dart';

void main() {
  runApp(const DestinyApp());
}

/// Model đại diện 1 đoạn story
class Story {
  final String text;
  final String choice1;
  final int next1; // index của story tiếp theo nếu chọn 1 (-1 = kết thúc)
  final String choice2;
  final int next2; // index của story tiếp theo nếu chọn 2 (-1 = kết thúc)

  Story({
    required this.text,
    required this.choice1,
    required this.next1,
    required this.choice2,
    required this.next2,
  });
}

/// StoryBrain: quản lý danh sách story và logic đi tiếp
class StoryBrain {
  final List<Story> _stories = [
    Story(
      text:
          "You wake up in a dark alley. A strange man offers you a glowing amulet. Do you accept it?",
      choice1: "Accept the amulet",
      next1: 1,
      choice2: "Refuse and walk away",
      next2: 2,
    ),
    Story(
      text:
          "The amulet warms in your hand and a portal appears. A voice asks if you want power or knowledge.",
      choice1: "Power",
      next1: 3,
      choice2: "Knowledge",
      next2: 4,
    ),
    Story(
      text:
          "You walk away. Suddenly the sky changes color and you are chased by shadow wolves.",
      choice1: "Run toward the lights",
      next1: 4,
      choice2: "Climb a wall to hide",
      next2: 5,
    ),
    Story(
      text:
          "Power consumes you; you defeat a guardian but lose a piece of your memory. You must decide to keep going or give up the amulet.",
      choice1: "Keep going",
      next1: 6,
      choice2: "Destroy the amulet",
      next2: 5,
    ),
    Story(
      text:
          "Knowledge floods your mind. You learn of a safe place far away. You can go there or help others.",
      choice1: "Go to the safe place",
      next1: -1, // -1 means kết thúc
      choice2: "Help others with what you know",
      next2: 6,
    ),
    Story(
      text:
          "You hide successfully but are found by a kind stranger who offers help. They ask you to join them.",
      choice1: "Join them",
      next1: -1,
      choice2: "Politely refuse and continue alone",
      next2: 6,
    ),
    Story(
      text:
          "Final challenge: a bridge collapses and you must choose between saving a stranger or saving an item you value. Your choice defines your destiny.",
      choice1: "Save the stranger",
      next1: -1,
      choice2: "Save the item",
      next2: -1,
    ),
  ];

  int _currentIndex = 0;

  Story get currentStory => _stories[_currentIndex];

  bool get isFinished => _currentIndex == -1 || currentStory.next1 == -1 && currentStory.next2 == -1;

  void restart() {
    _currentIndex = 0;
  }

  /// chuyển sang story tiếp theo theo lựa chọn (1 hoặc 2)
  void next(int choiceNumber) {
    if (_currentIndex == -1) return;
    final Story s = currentStory;
    int nextIndex = choiceNumber == 1 ? s.next1 : s.next2;
    if (nextIndex == -1) {
      _currentIndex = -1; // đánh dấu kết thúc
    } else {
      _currentIndex = nextIndex;
    }
  }

  /// lấy status: nếu đang kết thúc trả về true
  bool get ended => _currentIndex == -1;
}

class DestinyApp extends StatefulWidget {
  const DestinyApp({super.key});

  @override
  State<DestinyApp> createState() => _DestinyAppState();
}

class _DestinyAppState extends State<DestinyApp> {
  final StoryBrain _brain = StoryBrain();

  void _choose(int choiceNumber) {
    setState(() {
      _brain.next(choiceNumber);
    });

    if (_brain.ended) {
      // hiển thị dialog kết quả
      Future.delayed(const Duration(milliseconds: 150), () {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Kết thúc câu chuyện'),
            content: const Text('Bạn đã đến kết thúc. Muốn chơi lại không?'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('Thoát'),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _brain.restart();
                  });
                  Navigator.of(context).pop();
                },
                child: const Text('Chơi lại'),
              ),
            ],
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // nếu ended show placeholder text (dialog sẽ xuất hiện)
    final bool ended = _brain.ended;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Boss Level Challenge 2 - Destiny',
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.indigo.shade900, Colors.blue.shade700],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            minimum: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(height: 10),
                // Text hiển thị câu chuyện
                Expanded(
                  child: Center(
                    child: Text(
                      ended ? 'Kết thúc — mở hộp thoại kết quả' : _brain.currentStory.text,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        color: Colors.white,
                        height: 1.4,
                      ),
                    ),
                  ),
                ),

                // Nút lựa chọn
                Column(
                  children: [
                    // Choice 1 (màu đỏ như mẫu)
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: ended ? null : () => _choose(1),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade400,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text(
                          ended ? '—' : _brain.currentStory.choice1,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    // Choice 2 (màu xanh như mẫu)
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: ended ? null : () => _choose(2),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.lightBlue.shade400,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text(
                          ended ? '—' : _brain.currentStory.choice2,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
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
