// ignore_for_file: sized_box_for_whitespace

import 'dart:math';

import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_popup_card/flutter_popup_card.dart';
import 'package:gap/gap.dart';
import 'package:quiz_app/components.dart';
import 'package:quiz_app/models/questions_model.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, required this.index});
  final int index;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int? selectedItem;
  int score = 0;
  int currentIndex = 0; // Initialized to avoid LateInitializationError
  final controllerOfConfetti = ConfettiController();
  final controllerOfCountDown = CountDownController();
  bool isPlaying = false;
  double scale = 1.0;
  int duration = 0;

  @override
  void dispose() {
    controllerOfConfetti.dispose();
    controllerOfCountDown.isRestarted.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    currentIndex = widget.index;
  }

  @override
  void didUpdateWidget(covariant QuizScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.index != widget.index) {
      setState(() {
        currentIndex = widget.index;
        selectedItem = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text(
              'Simple Quiz',
              style: TextStyle(
                color: Colors.black,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
          ),
          body: Container(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: AnimatedScale(
                    scale: scale,
                    duration: Duration(milliseconds: 1000),
                    curve: Curves.easeInOut,
                    child: CircularCountDownTimer(
                      duration: 45,
                      initialDuration: 0,
                      controller: controllerOfCountDown,
                      width: 30,
                      height: 30,
                      ringColor: scale > 1.0 ? Colors.red : Colors.blue,
                      fillColor: Colors.orangeAccent,
                      backgroundColor: Colors.green[100]!,
                      strokeCap: StrokeCap.round,
                      textStyle: TextStyle(
                        fontSize: 18.0,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                      textFormat: CountdownTextFormat.S,
                      isReverse: true,
                      isReverseAnimation: true,
                      isTimerTextShown: true,
                      autoStart: true,
                      onComplete: () {
                        setState(() {
                          if (selectedItem != null) {
                            if (selectedItem != null &&
                                listOfQuestions[currentIndex].answers.values
                                        .toList()[selectedItem!] ==
                                    true) {
                              score += 10;
                            }
                            if (currentIndex < listOfQuestions.length - 1) {
                              currentIndex++;
                              selectedItem = null;
                            } else {
                              showPopupCard(
                                context: context,
                                builder: (context) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    child: PopupCard(
                                      elevation: 8,
                                      color: Colors.yellow,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          12.0,
                                        ),
                                      ),
                                      child: Container(
                                        width: double.infinity,
                                        padding: const EdgeInsets.all(12.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Center(
                                              child: Text(
                                                score >= 50
                                                    ? 'Quiz Completed! Your score: $score/${listOfQuestions.length * 10} you passed the test '
                                                    : 'Quiz Completed! Your score: $score/${listOfQuestions.length * 10} you failed the test try again',
                                                style: const TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceAround,
                                              children: [
                                                MaterialButton(
                                                  onPressed: () {
                                                    setState(() {
                                                      selectedItem = null;
                                                      currentIndex = 0;
                                                      controllerOfConfetti
                                                          .stop();
                                                      score = 0;
                                                    });
                                                    Navigator.pushReplacement(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            QuizScreen(
                                                              index: 0,
                                                            ),
                                                      ),
                                                    );
                                                  },
                                                  child: Text(
                                                    'Retry',
                                                    style: TextStyle(
                                                      color: Colors.purple,
                                                    ),
                                                  ),
                                                ),
                                                MaterialButton(
                                                  onPressed: () {
                                                    SystemNavigator.pop();
                                                  },
                                                  child: Text(
                                                    'Close App',
                                                    style: TextStyle(
                                                      color: Colors.red,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                                alignment: Alignment.center,
                                useSafeArea: true,
                                dimBackground: true,
                              );
                              if (score >= 50) {
                                controllerOfConfetti.play();
                              } else {
                                controllerOfConfetti.stop();
                              }
                            }
                            scale = 1.0;
                          } else {
                            if (currentIndex < listOfQuestions.length - 1) {
                              currentIndex++;
                              selectedItem = null;
                            } else {
                              showPopupCard(
                                context: context,
                                builder: (context) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    child: PopupCard(
                                      elevation: 8,
                                      color: Colors.yellow,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          12.0,
                                        ),
                                      ),
                                      child: Container(
                                        width: double.infinity,
                                        padding: const EdgeInsets.all(12.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Center(
                                              child: Text(
                                                score >= 50
                                                    ? 'Quiz Completed! Your score: $score/${listOfQuestions.length * 10} you passed the test '
                                                    : 'Quiz Completed! Your score: $score/${listOfQuestions.length * 10} you passed the test try again',
                                                style: const TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceAround,
                                              children: [
                                                MaterialButton(
                                                  onPressed: () {
                                                    setState(() {
                                                      selectedItem = null;
                                                      currentIndex = 0;
                                                      controllerOfConfetti
                                                          .stop();
                                                      score = 0;
                                                    });
                                                    Navigator.pushReplacement(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            QuizScreen(
                                                              index: 0,
                                                            ),
                                                      ),
                                                    );
                                                  },
                                                  child: Text(
                                                    'Retry',
                                                    style: TextStyle(
                                                      color: Colors.purple,
                                                    ),
                                                  ),
                                                ),
                                                MaterialButton(
                                                  onPressed: () {},
                                                  child: Text(
                                                    'Share',
                                                    style: TextStyle(
                                                      color: Colors.purple,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                                alignment: Alignment.center,
                                useSafeArea: true,
                                dimBackground: true,
                              );
                              if (score >= 50) {
                                controllerOfConfetti.play();
                              } else {
                                controllerOfConfetti.stop();
                              }
                            }
                          }
                        });
                        controllerOfCountDown.restart(duration: 45);
                      },
                      onChange: (value) {
                        duration = (int.parse(value) - 1);
                        value = duration.toString();
                        int remaining = int.parse(value);
                        if (remaining <= 10 && remaining > 0) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            if (mounted) {
                              setState(() {
                                scale = (scale == 1.0) ? 1.2 : 1.0;
                              });
                            }
                          });
                        }
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Text(
                    'Questions ${currentIndex + 1} / ${listOfQuestions.length}',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                Gap(35),
                Center(
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: MediaQuery.of(context).size.width,
                            height: 120,
                            margin: EdgeInsetsDirectional.symmetric(
                              horizontal: 15,
                            ),
                            padding: EdgeInsetsDirectional.symmetric(
                              vertical: 38,
                              horizontal: 30,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 1,
                                  blurRadius: 3,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Text(
                              textAlign: TextAlign.center,
                              listOfQuestions[currentIndex].question,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Positioned(
                            top: -30,
                            left: MediaQuery.of(context).size.width / 2 - 25,
                            child: CircleAvatar(
                              radius: 28,
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.question_mark,
                                color: Colors.green,
                                size: 30,
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: CircleAvatar(
                              radius: 18,
                              backgroundColor: Colors.green[100],
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: CircleAvatar(
                              radius: 18,
                              backgroundColor: Colors.green[100],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Gap(15),
                Expanded(
                  child: ListView.builder(
                    physics: BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedItem = index;
                          });
                        },
                        child: itemListOfAnswers(
                          context,
                          listOfQuestions[currentIndex].answers.keys
                              .toList()[index],
                          index,
                          selectedItem,
                        ),
                      );
                    },
                    itemCount: 4,
                  ),
                ),
                Gap(35),
                GestureDetector(
                  onTap: () {
                    if (selectedItem != null) {
                      setState(() {
                        if (listOfQuestions[currentIndex].answers.values
                                .toList()[selectedItem!] ==
                            true) {
                          score += 10;
                        }
                        if (currentIndex < listOfQuestions.length - 1) {
                          currentIndex++;
                          selectedItem = null;
                          controllerOfCountDown.restart(duration: 45);
                        } else {
                          showPopupCard(
                            context: context,
                            builder: (context) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                                child: PopupCard(
                                  elevation: 8,
                                  color: Colors.yellow,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(12.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Center(
                                          child: Text(
                                            score >= 50
                                                ? 'Quiz Completed! Your score: $score/${listOfQuestions.length * 10} you passed the test '
                                                : 'Quiz Completed! Your score: $score/${listOfQuestions.length * 10} you failed the test try again',
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            MaterialButton(
                                              onPressed: () {
                                                setState(() {
                                                  selectedItem = null;
                                                  currentIndex = 0;
                                                  controllerOfConfetti.stop();
                                                  score = 0;
                                                  controllerOfCountDown.restart(
                                                    duration: 45,
                                                  );
                                                });
                                                Navigator.pushReplacement(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        QuizScreen(index: 0),
                                                  ),
                                                );
                                              },
                                              child: Text(
                                                'Retry',
                                                style: TextStyle(
                                                  color: Colors.purple,
                                                ),
                                              ),
                                            ),
                                            MaterialButton(
                                              onPressed: () {
                                                SystemNavigator.pop();
                                              },
                                              child: Text(
                                                'Close App',
                                                style: TextStyle(
                                                  color: Colors.red,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                            alignment: Alignment.center,
                            useSafeArea: true,
                            dimBackground: true,
                          );
                          if (score >= 50) {
                            controllerOfConfetti.play();
                          } else {
                            controllerOfConfetti.stop();
                          }
                          controllerOfCountDown.pause();
                        }
                      });
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Please select an answer')),
                      );
                    }
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: 50,
                    margin: EdgeInsets.symmetric(horizontal: 20, vertical: 35),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: LinearGradient(
                        colors: [Colors.green, Colors.orange, Colors.red],
                        begin: Alignment.centerRight,
                        end: Alignment.centerLeft,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        currentIndex < listOfQuestions.length - 1
                            ? 'Next'
                            : 'Submit',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          backgroundColor: Colors.green[100],
        ),
        Align(
          child: ConfettiWidget(
            confettiController: controllerOfConfetti,
            shouldLoop: true,
            blastDirection: -pi / 2,
          ),
        ),
      ],
    );
  }
}
