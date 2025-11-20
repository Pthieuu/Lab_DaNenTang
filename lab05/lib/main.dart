import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const XylophoneApp());
}

class XylophoneApp extends StatelessWidget {
  const XylophoneApp({super.key});

  void playSound(int noteNumber) {
    final player = AudioPlayer();
    player.play(AssetSource('note$noteNumber.wav'));
  }

  Widget buildKey({required Color color, required int noteNumber}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 16.0), // 👉 tạo khoảng cách giữa các phím
      child: SizedBox(
        height: 100, // 👉 điều chỉnh độ cao mỗi phím
        width: double.infinity,
        child: TextButton(
          style: TextButton.styleFrom(
            backgroundColor: color,
            padding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50), // 👉 bo góc đều hai đầu
            ),
          ),
          onPressed: () => playSound(noteNumber),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                buildKey(color: Colors.red, noteNumber: 1),
                buildKey(color: Colors.orange, noteNumber: 2),
                buildKey(color: Colors.yellow, noteNumber: 3),
                buildKey(color: Colors.green, noteNumber: 4),
                buildKey(color: Colors.teal, noteNumber: 5),
                buildKey(color: Colors.blue, noteNumber: 6),
                buildKey(color: Colors.purple, noteNumber: 7),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
