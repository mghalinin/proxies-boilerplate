class Stage {
  final String prompt;
  final String answer;
  final String hint;

  Stage({
    required this.prompt,
    required this.answer,
    required this.hint,
  });

  factory Stage.fromJson(Map<String, dynamic> json) {
    return Stage(
      prompt: json['prompt'] as String,
      answer: json['answer'] as String,
      hint: json['hint'] as String,
    );
  }
}

class StageResult {
  final int stageIndex;
  final bool cleared;
  final int missCount;
  final bool hintUsed;

  StageResult({
    required this.stageIndex,
    required this.cleared,
    required this.missCount,
    required this.hintUsed,
  });
}