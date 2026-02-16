
import 'package:flutter/material.dart';

class AnswersButton extends StatelessWidget {
  const AnswersButton( {super.key,required this.answerText, required this.onTap});

  final String answerText;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return   Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(
              horizontal: 40,
              vertical: 10
          ),
          minimumSize: Size(double.infinity, 40),

          backgroundColor: const Color.fromARGB(255, 10, 84, 175),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
        ),
        child: Text(
          answerText,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
