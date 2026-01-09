import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}




class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  String activateDice = 'assets/images/dice-1.png';

  void rollDice() {
    setState(() {
      var dice = Random().nextInt(6) + 1;
      activateDice = 'assets/images/dice-$dice.png';
      print(activateDice);
    });
  }


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.white,Colors.blue,Colors.green],
            ),
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(activateDice, width: 200,),
              TextButton(
                style: TextButton.styleFrom(
                backgroundColor: Colors.white,
                padding: EdgeInsets.all(16),
                ),
              onPressed: rollDice,
              child: Text("Roll the Dice"),
              ),
            ],
          )

        ),

      ),
    );
  }
}
