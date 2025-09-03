import 'dart:math';

import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int diceNumber = 1;

  // roll dice
  void rollDice(){
    setState(() {
      diceNumber = Random().nextInt(6) + 1;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     // backgroundColor: Colors.blueGrey[700],

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // image
            Image.asset("assets/images/$diceNumber.png",
            width: 150,
            height: 150,
            ),
        
            SizedBox(height: 20),
        
            // button
            ElevatedButton(
              onPressed: rollDice, 
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black
              ),
              child: Text("Roll Dice",
              style: TextStyle(
                fontSize: 20,
                color: Colors.white
              ),
              ),
              ),
        
          ],
        ),
      ),
    );
  }
}