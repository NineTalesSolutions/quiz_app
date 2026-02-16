import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/questions_summary.dart';
import 'package:quiz_app/start_screen.dart';


class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key,required this.chooseAnswers, required this.onRestart});

  final List<String> chooseAnswers;
  final VoidCallback onRestart;

  List<Map<String, Object>> getSummaryData(){
    final List<Map<String, Object>> summary = [];

    for(var i = 0; i <chooseAnswers.length; i++ ){

      summary.add({
        'question_index' : i,
        'question' : questions[i].text,
        'correct_answer': questions[i].answers[0],
        'user_answer': chooseAnswers[i],
      });

    }

    return summary;
  }


  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final numTotalQuestions = questions.length;
    final numCorrectQuestions = summaryData.where((data){
      return data['user_answer'] == data['correct_answer'];
    }).length;


    return SizedBox(
      width: double.infinity,

      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'You answered $numCorrectQuestions out of $numTotalQuestions questions correctly!',
                textAlign: TextAlign.left,
                style: GoogleFonts.lato(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
              ),
              ),
              const SizedBox(height: 10),
              Text('List of answers and questions..',
                textAlign: TextAlign.left,
                style: GoogleFonts.lato(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 30),
        
              Expanded(child: QuestionsSummary(summaryData: summaryData)),
        
              const SizedBox(height: 10),
              Center(
                child: TextButton(
                    onPressed: onRestart,
                    child: Text('Restart Quiz!',
                      style: GoogleFonts.lato(
                      color: Colors.white,
                      fontSize: 14,
                    ),),
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}
