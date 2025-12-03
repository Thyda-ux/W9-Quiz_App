import '../model/question.dart';
import '../model/quiz.dart';

class QuizMockRepository {
  Quiz loadQuiz() {
    return Quiz(
      title: "General knowledge Quiz",
      questions: [
      Question(
        id: 1,
        text: "What is the capital of France?",
        choices: ["Berlin", "Paris", "Rome"],
        correctIndex: 1,
      ),

      Question(
        id: 2,
        text: "How many continents are there?",
        choices: ["5", "6", "7"],
        correctIndex: 2,
      ),
 
      Question(
        id: 3, 
        text: "Who is the best teacher ?", 
        choices: ["Ronan", "Hongly", "Leangsiv"], 
        correctIndex: 0,
      ),

      Question(
        id: 4, 
        text: "What is the best color?", 
        choices: ["Blue", "Red", "Green"], 
        correctIndex: 0,
        ),
      ],
    );
  }
}