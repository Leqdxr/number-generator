import 'dart:math';

import 'package:material_ui/material_ui.dart';

class NumberGeneratorPage extends StatefulWidget {
  const new({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

final class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  final Random random = Random();
  final int maxTries = 10;
  int leftNumber = 0;
  int rightNumber = 0;
  int correct = 0;
  int incorrect = 0;
  String message = "";
  Color messageColor = Colors.green;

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

      if (correct + incorrect == maxTries) {
        if (correct > incorrect) {
          message = "You win";
          messageColor = Colors.green;
        } else if (incorrect > correct) {
          message = "You lose";
          messageColor = Colors.red;
        } else {
          message = "Draw";
          messageColor = Colors.blue;
        }
      }
      generateNumbers();
    });
  }

  void reset() {
    setState(() {
      correct = 0;
      incorrect = 0;
      message = "";
      generateNumbers();
    });
  }

  @override
  Widget build(BuildContext context) {
    final tries = correct + incorrect;
    final gameOver = tries == maxTries;
    final buttonStyle = ElevatedButton.styleFrom(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      textStyle: TextStyle(fontSize: 28, fontWeight: .bold),
    );

    return Scaffold(
      backgroundColor: Colors.white,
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
                  style: buttonStyle,
                  onPressed: gameOver
                      ? null
                      : () => checkGuess(leftNumber, rightNumber),
                  child: Text("$leftNumber"),
                ),
                ElevatedButton(
                  style: buttonStyle,
                  onPressed: gameOver
                      ? null
                      : () => checkGuess(rightNumber, leftNumber),
                  child: Text("$rightNumber"),
                ),
              ],
            ),
            SizedBox(height: 40),
            Text(
              "Result",
              style: TextStyle(
                color: Colors.blue,
                fontSize: 24,
                fontWeight: .bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              "Tries: $tries/$maxTries",
              style: TextStyle(color: Colors.blue, fontSize: 18),
            ),
            Text(
              "Correct: $correct",
              style: TextStyle(color: Colors.blue, fontSize: 18),
            ),
            Text(
              "Incorrect: $incorrect",
              style: TextStyle(color: Colors.blue, fontSize: 18),
            ),
            SizedBox(height: 24),
            Text(
              message,
              style: TextStyle(color: messageColor, fontSize: 22),
            ),
            SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              onPressed: reset,
              child: Text("Reset"),
            ),
          ],
        ),
      ),
    );
  }
}
