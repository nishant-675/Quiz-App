import 'dart:convert';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:second_app/answer_button.dart';
import 'package:html_character_entities/html_character_entities.dart';

class OnlineGKScreen extends StatefulWidget {
  OnlineGKScreen({required this.onQuizComplete, super.key});
  final void Function(int score, int total) onQuizComplete;
  @override
  State<OnlineGKScreen> createState() {
    return _OnlineGKScreenState();
  }
}

class _OnlineGKScreenState extends State<OnlineGKScreen> {
  List<String> shuffledAnswers = [];
  List gkQuestions = []; // its a empty list for questions from internet.
  bool isLoading =
      true; // it is true because we are now searching questions from internet.
  var currentQuestionIndex = 0;
  int score = 0;
  int wrongAnswer = 0;
  String? selectedOption;
  bool hasUseranswered = false;
  @override
  void initState() {
    super.initState();
    fetchQuestions();
  }

  Future<void> fetchQuestions() async {
    final url = Uri.parse(
      'https://opentdb.com/api.php?amount=50&category=9&difficulty=easy&type=multiple',
    );

    try {
      // error event handler used when we have any doubt of occuring error in near future .
      final response = await http.get(
        url,
      ); // through http , it sends request to internet and collect data from it .
      if (response.statusCode == 200) {
        // iska mtlb hai internet request successful rahi.
        final data = jsonDecode(
          response.body,
        ); //translate third party app data in dart language or 'string'
        setState(() {
          gkQuestions =
              data['results']; // we put all questions in our list which we made earlier
          isLoading = false; // loading work done, so loading will be closed
          loadCurrentAnswers(); // we sent options of questions to mix them
        });
      }
    } catch (error) {
      print("Internet Connection error: $error");
    }
  }

  void loadCurrentAnswers() {
    if (gkQuestions.isEmpty) return;
    var currentQuestion = gkQuestions[currentQuestionIndex];
    List<String> answers = List<String>.from(
      currentQuestion['incorrect_answers'],
    );
    answers.add(currentQuestion['correct_answer']);
    answers.shuffle();
    shuffledAnswers = answers;
  }

  void answerQuestion(String selectedAnswer) {
    //hme pta chle ki user ne konsa option select kiya hai
    if (selectedAnswer == gkQuestions[currentQuestionIndex]['correct_answer']) {
      score++;
    } else {
      setState(() {
        wrongAnswer++;
      });
    }
    if (wrongAnswer == 3) {
      print("Game Over!");
      int totalAttempted = currentQuestionIndex + 1;
      widget.onQuizComplete(score, totalAttempted);
      return;
    }
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (!mounted) return;
      setState(() {
        selectedOption = null;
        hasUseranswered = false;
        if (currentQuestionIndex < gkQuestions.length - 1) {
          currentQuestionIndex++;
          loadCurrentAnswers(); // next question k options ko mix karne k liye
        } else {
          print("Quiz end!");
          widget.onQuizComplete(score, gkQuestions.length);
        }
      });
    });
  }

  @override
  Widget build(context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final currentQuestion = gkQuestions[currentQuestionIndex];
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          margin: EdgeInsets.only(bottom: 30, top: 70),
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.red),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,

            children: [
              Icon(
                wrongAnswer > 2
                    ? Icons.favorite_outline_rounded
                    : Icons.favorite,
                color: wrongAnswer > 2 ? Colors.grey : Colors.red,
                size: 50,
              ),
              const SizedBox(width: 14),
              Icon(
                wrongAnswer > 1
                    ? Icons.favorite_border_rounded
                    : Icons.favorite,
                color: wrongAnswer > 1 ? Colors.grey : Colors.red,
                size: 50,
              ),
              const SizedBox(width: 14),
              Icon(
                wrongAnswer > 0
                    ? Icons.favorite_outline_rounded
                    : Icons.favorite,
                color: wrongAnswer > 0 ? Colors.grey : Colors.red,
                size: 50,
              ),
              const SizedBox(width: 14),
            ],
          ),
        ),
        const SizedBox(height: 10),

        Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 25),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Colors.black,
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),

          child: Text(
            HtmlCharacterEntities.decode(
            currentQuestion['question'].toString()), // text comes from google
            textAlign: TextAlign.center,
            style: GoogleFonts.lato(
              color: Colors.black,
              fontSize: 25,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        SizedBox(height: 30),
        ...shuffledAnswers.map((answer) {
          return AnswerButton(
            answerText: answer,
            correctAnswer: gkQuestions[currentQuestionIndex]['correct_answer'],
            selectedAnswer: selectedOption,
            isAnswered: hasUseranswered,
            onTap: () {
              setState(() {
                selectedOption = answer;
                hasUseranswered = true;
              });
              answerQuestion(answer);
            },
          );
        }),
        const Spacer(),
      ],
    );
  }
}
