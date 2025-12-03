import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/quiz_mock_repository.dart';
import 'package:flutter_application_1/model/player_submission.dart';
import 'package:flutter_application_1/model/quiz.dart';
import 'package:flutter_application_1/ui/screens/welcome_screen.dart';
import 'package:flutter_application_1/ui/screens/question_screen.dart';
import 'package:flutter_application_1/ui/screens/result_screen.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  Quiz quiz = QuizMockRepository().loadQuiz();
  PlayerSubmission submission = PlayerSubmission();
  int currentQuestion = -1;

  void resetQuiz() {
    setState(() {
      quiz = QuizMockRepository().loadQuiz();
      submission = PlayerSubmission();
      currentQuestion = -1;
    });
  }

  void beginQuiz() {
    setState(() {
      currentQuestion = 0;
    });
  }

  void goToNextQuestion() {
    setState(() {
      currentQuestion++;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screen;

    if (currentQuestion == -1) {
      screen = WelcomeScreen(
        quiz: quiz,
        onStartPressed: beginQuiz,
      );
    } 
    else if (currentQuestion < quiz.questions.length) {
      screen = QuestionScreen(
        quiz: quiz,
        questionIndex: currentQuestion,
        submission: submission,
        onNext: goToNextQuestion,
      );
    } 
    else {
      screen = ResultScreen(
        quiz: quiz,
        submission: submission,
        onRestart: resetQuiz,
      );
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: screen,
    );
  }
}
