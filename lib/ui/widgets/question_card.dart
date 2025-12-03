import 'package:flutter/material.dart';
import '../../model/question.dart';
import 'choice_tile.dart';

class QuestionCard extends StatelessWidget {
  final Question question;
  final int? selectedIndex;
  final Function(int) onSelect;

  const QuestionCard({
    super.key,
    required this.question,
    required this.selectedIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          question.text,
          style: const TextStyle(fontSize: 20),
        ),
        ...List.generate(
          question.choices.length,
          (i) => ChoiceTile(
            text: question.choices[i],
            isSelected: selectedIndex == i,
            onPressed: () => onSelect(i),
          ),
        ),
      ],
    );
  }
}
