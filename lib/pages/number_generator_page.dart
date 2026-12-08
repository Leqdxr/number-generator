import 'dart:math';

import 'package:material_ui/material_ui.dart';

class NumberGeneratorPage extends StatefulWidget {
  const new({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

final class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  final Random random = Random();
  int leftNumber = 0;
  int rightNumber = 0;
  int correct = 0;
  int incorrect = 0;

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  void generateNumbers() {
    leftNumber = random.nextInt(100);
    do {
      rightNumber = random.nextInt(100);
    } while (rightNumber == leftNumber);
  }

  void checkGuess(int picked, int other) {
    setState(() {
      if (picked > other) {
        correct++;
      } else {
        incorrect++;
      }
      generateNumbers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Number Generator",
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Row(
              mainAxisAlignment: .spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => checkGuess(leftNumber, rightNumber),
                  child: Text("$leftNumber"),
                ),
                ElevatedButton(
                  onPressed: () => checkGuess(rightNumber, leftNumber),
                  child: Text("$rightNumber"),
                ),
              ],
            ),
            SizedBox(height: 40),
            Text("Result"),
            Text("Correct: $correct"),
            Text("Incorrect: $incorrect"),
          ],
        ),
      ),
    );
  }
}
