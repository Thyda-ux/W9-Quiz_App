import 'package:flutter_application_1/model/question.dart';

class PlayerSubmission {
  final List<int> chosenAnswers = [];

  void recordAnswer(int index) {
    chosenAnswers.add(index);
  }

  int calculateScore(List<Question> questions) {
    int score = 0;
    for (int i =0; i < chosenAnswers.length; i++) {
      if (chosenAnswers[i] == questions[i].correctIndex) {
        score++;
      }
    }
    return score;
  }
}