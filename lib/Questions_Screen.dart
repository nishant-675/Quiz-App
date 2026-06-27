import 'package:flutter/material.dart';
import 'package:second_app/answer_button.dart';
import 'package:second_app/data/questions.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:second_app/quiz_timer.dart';
import 'package:second_app/result_screen.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key, required this.onSelectAnswer});
  final void Function(String answer) onSelectAnswer;

  @override
  State<QuestionsScreen> createState() {
    return _QuestionsScreenState();
  }
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  int _timeLeft = 15;
  late QuizTimer _quizTimer;
  List<String> shuffledAnswers = [];
  String? selectedOption;
  bool hasUserAnswered = false;
  @override
  void initState() {
    super.initState();
    shuffledAnswers = questions[currentQuestionIndex].getShuffledAnswers();
    _quizTimer = QuizTimer(
      startSeconds: 15,
      OnTick: (seconds) {
        setState(() {
          _timeLeft = seconds;
        });
      },
      OnTimeUp: () {
        answerQuestion('');
      },
    );
    _quizTimer.start();
  }

  var currentQuestionIndex = 0;
  void answerQuestion(String selectedAnswer) {
    _quizTimer.stop();
    if (selectedAnswer.isNotEmpty) {
      widget.onSelectAnswer(selectedAnswer);
    } else {
      widget.onSelectAnswer('skipped');
    }

    // Widget. ka use hum main class(upar wali class) se onselect function ko call karne k liye kar rhe hain.
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (!mounted) return;
      setState(() {
         selectedOption = null;
        hasUserAnswered = false;
        if (currentQuestionIndex < questions.length - 1) {
           currentQuestionIndex += 1;
        _timeLeft = 15;
        shuffledAnswers = questions[currentQuestionIndex].getShuffledAnswers();
        _quizTimer.start();
      }
    });
    
    });
    
      
  
    }
  

  @override
  Widget build(context) {
    final currentQuestion = questions[currentQuestionIndex];

    return SizedBox(
      width: double.infinity,
      child: Container(
        
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 50,top: 100),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.amber.shade100,
                border: Border.all(
                  color:  Colors.amber.shade400,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(10),
              ),

              child: Text(
                'Time Left : $_timeLeft seconds',
                style: GoogleFonts.lato(
                  color: Colors.amber.shade900,
                  fontSize: 25,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),

            Container(width: double.infinity,
        margin: EdgeInsets.symmetric(horizontal: 24,vertical: 20),
        padding: EdgeInsets.symmetric(horizontal: 24,vertical: 32),
        decoration: BoxDecoration(color: Colors.white,
        borderRadius: BorderRadius.circular(28,),
        boxShadow: [BoxShadow(color: Colors.black,
        blurRadius: 15,
        offset: const Offset(0,8))
          ]  ,
              ),
              child: Text(
                currentQuestion.text,
                textAlign: TextAlign.center,
                style: GoogleFonts.lato(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 40),

            ...shuffledAnswers.map((answer) {
              return AnswerButton(
                answerText: answer,
                selectedAnswer: selectedOption,
                isAnswered: hasUserAnswered,
                correctAnswer: currentQuestion.answers[0],
                onTap: () {
                  setState(() {
                    selectedOption = answer;
                    hasUserAnswered = true;
                  });
                  answerQuestion(answer);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
