import 'dart:math';

import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MaterialApp(home: Balls()));
}

class Balls extends StatefulWidget {
  const Balls({super.key});

  @override
  State<Balls> createState() => _BallsState();
}

class _BallsState extends State<Balls> {
  var ballNumber = 0;
  void ballNumbers() {
    ballNumber = Random().nextInt(5) + 1;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '8Ball',
          style: TextStyle(
            fontSize: 30,
            color: Colors.white,
            fontWeight: FontWeight.bold,
            decoration: TextDecoration.underline,
          ),
        ),
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () {
                setState(() {
                  ballNumbers();
                });
              },
              child: Image.asset('assets/images/ball$ballNumber.png'),
            ),
          ],
        ),
      ),
    );
  }
}
