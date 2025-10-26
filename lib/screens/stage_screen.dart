import 'package:flutter/material.dart';
import '../models/stage_model.dart';
import 'result_screen.dart';

class StageScreen extends StatefulWidget {
  final List<Stage> stages;

  const StageScreen({Key? key, required this.stages}) : super(key: key);

  @override
  State<StageScreen> createState() => _StageScreenState();
}

class _StageScreenState extends State<StageScreen> {
  int currentStageIndex = 0;
  int missCount = 0;
  bool hintUsed = false;
  String? hintText;
  String feedbackMessage = '';
  Color feedbackColor = Colors.black;

  final TextEditingController _answerController = TextEditingController();
  final List<StageResult> results = [];

  @override
  void dispose() {
    _answerController.dispose();
    super.dispose();
  }

  void _submitAnswer() {
    final userAnswer = _answerController.text.trim().toLowerCase();
    final correctAnswer = widget.stages[currentStageIndex].answer.toLowerCase();

    if (userAnswer == correctAnswer) {
      // Correct answer
      results.add(
        StageResult(
          stageIndex: currentStageIndex,
          cleared: true,
          missCount: missCount,
          hintUsed: hintUsed,
        ),
      );

      setState(() {
        feedbackMessage = 'Correct! Moving to next stage...';
        feedbackColor = Colors.green;
      });

      Future.delayed(const Duration(seconds: 1), () {
        _moveToNextStage();
      });
    } else {
      // Wrong answer
      setState(() {
        missCount++;
        feedbackMessage = 'Wrong! ${3 - missCount} attempts left';
        feedbackColor = Colors.red;
      });

      if (missCount >= 3) {
        // Stage failed
        results.add(
          StageResult(
            stageIndex: currentStageIndex,
            cleared: false,
            missCount: missCount,
            hintUsed: hintUsed,
          ),
        );

        setState(() {
          feedbackMessage = 'Stage Failed! Moving to next...';
        });

        Future.delayed(const Duration(seconds: 1), () {
          _moveToNextStage();
        });
      }
    }
  }

  void _moveToNextStage() {
    if (currentStageIndex < widget.stages.length - 1) {
      setState(() {
        currentStageIndex++;
        missCount = 0;
        hintUsed = false;
        hintText = null;
        feedbackMessage = '';
        _answerController.clear();
      });
    } else {
      // All stages completed
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              ResultScreen(results: results, totalStages: widget.stages.length),
        ),
      );
    }
  }

  void _showHint() {
    if (!hintUsed) {
      setState(() {
        hintUsed = true;
        hintText = widget.stages[currentStageIndex].hint;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentStage = widget.stages[currentStageIndex];

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text(
          'Stage ${currentStageIndex + 1} of ${widget.stages.length}',
        ),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Progress indicator
              LinearProgressIndicator(
                value: (currentStageIndex + 1) / widget.stages.length,
                backgroundColor: Colors.grey.shade300,
                minHeight: 8,
              ),
              const SizedBox(height: 30),

              // Stage prompt
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    currentStage.prompt,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Miss counter
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.close, color: Colors.red),
                  const SizedBox(width: 8),
                  Text(
                    'Misses: $missCount / 3',
                    style: TextStyle(
                      fontSize: 16,
                      color: missCount > 0 ? Colors.red : Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Hint display
              if (hintText != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.amber),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.lightbulb, color: Colors.amber),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Hint: $hintText',
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 20),

              // Answer input
              TextField(
                controller: _answerController,
                decoration: InputDecoration(
                  labelText: 'Your Answer',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  prefixIcon: const Icon(Icons.edit),
                ),
                onSubmitted: (_) => _submitAnswer(),
              ),
              const SizedBox(height: 20),

              // Feedback message
              if (feedbackMessage.isNotEmpty)
                Text(
                  feedbackMessage,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: feedbackColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              const SizedBox(height: 20),

              // Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: hintUsed ? null : _showHint,
                      icon: const Icon(Icons.lightbulb_outline),
                      label: Text(hintUsed ? 'Hint Used' : 'Show Hint'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                        backgroundColor: Colors.amber,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      onPressed: _submitAnswer,
                      icon: const Icon(Icons.check),
                      label: const Text('Submit'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                        backgroundColor: Colors.green,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
