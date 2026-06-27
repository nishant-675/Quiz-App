

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:second_app/online_gk_screen.dart';
class HomeScreen extends StatelessWidget {
   const HomeScreen(this.startQuiz,this.startGKQuiz,{super.key});
  final void Function() startQuiz; 
  final void Function() startGKQuiz;
  @override
  Widget build(context) {
    return Align(alignment: Alignment(0,-0.3),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset('assets/images/quiz-logo.png', width: 300,
          color: const Color.fromARGB(195, 0, 0, 0)),
          SizedBox(height: 30,),

          Text('Test your brain',
          style:GoogleFonts.lato(
            color: const Color.fromARGB(255, 0, 0, 0),
            fontSize: 40
            , fontWeight: FontWeight.w600)
          ) ,
         SizedBox(height: 30,),
        
        OutlinedButton.icon(onPressed:startGKQuiz,
        style: OutlinedButton.styleFrom(padding: 
        const EdgeInsets.symmetric(horizontal: 30,vertical: 30),),

          
        icon: const  Icon(Icons.language,size:40,color: Colors.black,),
        label: Text("Online Quiz",style: GoogleFonts.lato(fontSize: 30,
        fontWeight: FontWeight.w800),),
        ),
        const SizedBox(height: 20,),
        
         OutlinedButton.icon(
           onPressed:startQuiz
           , 
           style:OutlinedButton.styleFrom(
            foregroundColor: Colors.black,

            padding: EdgeInsets.symmetric(horizontal: 30,vertical: 30),
  
           ),
           

          icon: Icon(Icons.arrow_forward,size: 40,color: Colors.black,),  
         label: Text("Offline Quiz",style:GoogleFonts.lato(
         fontSize: 30,
         color: Colors.deepPurpleAccent,
         fontWeight: FontWeight.bold
         ) ,), 
      ),
        ],
      ),
    );
  }
}
