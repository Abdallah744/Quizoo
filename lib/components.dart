import 'package:flutter/material.dart';
import 'package:quiz_app/constant.dart';
import 'package:quiz_app/screenes/page_view.dart';

Future<void> startQuiz(BuildContext context, int duration) async {
  await Future.delayed(Duration(seconds: duration));
  Navigator.of(
    context,
  ).pushReplacement(MaterialPageRoute(builder: (context) => PageViewScreen()));
}

Widget itemListOfAnswers(
  BuildContext context,
  String answer,
  int index,
  int? selectedItemIndex,
) => Container(
  width: MediaQuery.of(context).size.width,
  height: 50,
  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
  alignment: Alignment.center,
  decoration: BoxDecoration(
    color: selectedItemIndex == index ? correctAnswerColor : answerColor,
    borderRadius: BorderRadius.circular(10),
  ),
  child: Text(
    answer,
    textAlign: TextAlign.center,
    style: TextStyle(
      fontSize: 16,
      color: selectedItemIndex == index ? Colors.white : Colors.black,
    ),
  ),
);
