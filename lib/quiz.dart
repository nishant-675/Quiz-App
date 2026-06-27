import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:second_app/gk_result_screen.dart';
import 'package:second_app/online_gk_screen.dart';
import 'package:second_app/Questions_Screen.dart';
import 'package:second_app/data/questions.dart';
import 'package:second_app/home_screen.dart';
import 'package:second_app/result_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});
  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  List<String> selectedAnswers = [];

  int gkScore = 0;
  int gkTotalQuestion = 0;
  void goToGkResultScreen(int finalScore, int totalQuestion) {
    setState(() {
      gkScore = finalScore;
      gkTotalQuestion = totalQuestion;
      activeScreen = 'gkResultScreen';
    });
  }

  var activeScreen = 'home-screen';
  void switchScreen() {
    setState(() {
      activeScreen = 'questions-screen';
    });
  }

  void switchToGKScreen() {
    setState(() {
      activeScreen = 'online-gk-screen';
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);
    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = 'result-screen';
      });
    }
  }

  void restartQuiz() {
    setState(() {
      selectedAnswers = [];
      gkScore = 0;
      gkTotalQuestion = 0;
      activeScreen = 'Home-Screen';
    });
  }

  @override
  Widget build(context) {
    Widget screenWidget = HomeScreen(switchScreen, switchToGKScreen);
    if (activeScreen == 'questions-screen') {
      screenWidget = QuestionsScreen(onSelectAnswer: chooseAnswer);
    }
    if (activeScreen == 'online-gk-screen') {
      screenWidget = OnlineGKScreen(onQuizComplete: goToGkResultScreen);
    }
    if (activeScreen == 'result-screen') {
      screenWidget = ResultScreen(
        chosenAnswer: selectedAnswers,
        restartQuiz: restartQuiz,
      ); // dusre wala restart quiz result screen mein jo constructor function pass kiya tha . vo hai . same naming ho gyi
    }
    if (activeScreen == 'gkResultScreen') {
      screenWidget = gkResultScreen(
        finalScore: gkScore,
        playAgain: restartQuiz,
        totalQuestion: gkTotalQuestion,
      );
    }
    ;

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.black26,
                CupertinoColors.extraLightBackgroundGray,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomCenter,
            ),
          ),
          child: screenWidget,
        ),
      ),
    );
  }
}
