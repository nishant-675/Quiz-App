import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:second_app/data/questions.dart';

class QuestionsSummary extends StatelessWidget {
  QuestionsSummary(this.summaryData, {super.key});
  List<Map<String, Object>> summaryData;
  @override
  Widget build(context) {
   
    return SizedBox(
      height: 300,

      child: SingleChildScrollView(
        child: Column(
          children: summaryData.map((data) {
             final isCorrectAnswer = data['User_Answer'] == data['Correct_Answer'];
            return Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 50,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isCorrectAnswer ? Colors.green : Colors.redAccent,
                  ),
                  child: Text(
                    ((data['index_question'] as int) + 1).toString(),
                    style: GoogleFonts.lato(
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data['Question'] as String,
                        style: GoogleFonts.lato(
                          fontSize: 25,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        data['User_Answer'] as String,
                        style: TextStyle(fontSize: 25, color: Colors.redAccent),
                      ),
                      SizedBox(height: 5),
                      Text(
                        data['Correct_Answer'] as String,
                        style: GoogleFonts.lato(
                          color: Colors.green,
                          fontSize: 25,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
    ;
  }
}
