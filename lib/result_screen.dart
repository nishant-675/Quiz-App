import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:second_app/data/questions.dart';
import 'package:second_app/questions_summary.dart';
import 'package:second_app/data/questions.dart';

class ResultScreen extends StatelessWidget {
const  ResultScreen({required this.restartQuiz,
required this.chosenAnswer, super.key});
  final void Function() restartQuiz;

  
  final List<String> chosenAnswer;
  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];
    for (var i = 0; i < chosenAnswer.length; i++) {
      summary.add({
        'index_question': i,
        'Question': questions[i].text,
        'Correct_Answer': questions[i].answers[0],
        'User_Answer': chosenAnswer[i],
      });
    }
    return summary;
  }

  @override
  Widget build(context) {
    final summaryData = getSummaryData();
    final numTotalQuestions = questions.length;
    final numCorrectQuestions = summaryData.where((data) {
      return data['User_Answer'] == data['Correct_Answer'];
    }).length;

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: EdgeInsets.all(40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(margin:EdgeInsets.only(bottom:2,top: 50),
              child: Text(
                'You answered $numCorrectQuestions out of $numTotalQuestions questions correctly'
                ,
              
                textAlign: TextAlign.center,
                style: GoogleFonts.lato(
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                  color: Colors.indigo,
                ),
              ),
            ),
            QuestionsSummary(summaryData),

            ElevatedButton.icon(
              onPressed: restartQuiz,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.greenAccent),
              icon: Icon(Icons.refresh, size: 40),
              label: Text(
                'Restart Quiz',
                style: GoogleFonts.lato(
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                  color: Colors.deepPurple,
                  
                  
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
