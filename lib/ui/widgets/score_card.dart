import 'package:flutter/material.dart';

class ScoreCard extends StatelessWidget {
  final int score;
  final int total;

  const ScoreCard({
    super.key,
    required this.score,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      "You scored $score out of $total",
      style: const TextStyle(fontSize: 24),
    );
  }
}
