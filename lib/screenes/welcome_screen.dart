import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../components.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  initState() {
    super.initState();
    startQuiz(context, 5);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green, Colors.orange, Colors.red],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 100,
                backgroundImage: AssetImage('assets/images/icon.png'),
              ),
              Gap(50),
              CircularProgressIndicator(color: Colors.white, strokeWidth: 5),
              Gap(120),
            ],
          ),
        ),
      ),
      backgroundColor: Colors.white,
    );
  }
}
