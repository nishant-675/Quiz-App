import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AnswerButton extends StatelessWidget {
  const AnswerButton({
    required this.answerText,
    required this.onTap,
    required this.correctAnswer,
    required this.isAnswered,
    required this.selectedAnswer,
    super.key,
  });
  final String answerText;
  final void Function() onTap;
  final String correctAnswer;
  final String? selectedAnswer;
  final bool isAnswered;
  Color getButtonColor() {
    if (!isAnswered) {
      return Colors.black;
    }
    if (answerText == correctAnswer) {
      return Colors.green;
    }
    if (answerText == selectedAnswer && selectedAnswer != correctAnswer) {
      return Colors.red;
    }
    return Colors.black;
  }

  @override
  Widget build(context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal:0.6,vertical: 05),
      child: SizedBox(width: double.infinity,
        child: ElevatedButton(
          onPressed: isAnswered ? null : onTap,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16,),
            backgroundColor: getButtonColor(),
            disabledBackgroundColor: getButtonColor(),
            foregroundColor: Colors.white,
            disabledForegroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        
          child: Text(
            answerText,
            textAlign: TextAlign.center,
            style: GoogleFonts.lato(fontSize: 20, fontWeight: FontWeight.w900),
          ),
        ),
      ),
    );
  }
}
