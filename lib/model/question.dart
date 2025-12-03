class Question {
  final int id;
  final String text;
  final List<String> choices;
  final int correctIndex;

 Question({
    required this.id,
    required this.text,
    required this.choices,
    required this.correctIndex,
 });
}