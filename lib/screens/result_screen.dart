import 'package:flutter/material.dart';
import '../models/stage_model.dart';
import 'start_screen.dart';

class ResultScreen extends StatelessWidget {
  final List<StageResult> results;
  final int totalStages;

  const ResultScreen({
    Key? key,
    required this.results,
    required this.totalStages,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final allCleared = results.every((r) => r.cleared);
    final totalHints = results.where((r) => r.hintUsed).length;
    final totalMisses = results.fold(0, (sum, r) => sum + r.missCount);
    final isPerfectRun = allCleared && totalHints == 0 && totalMisses == 0;

    String mainMessage;
    late MaterialColor mainColor;

    IconData mainIcon;

    if (isPerfectRun) {
      mainMessage = 'Perfect Run!';
      mainColor = Colors.amber;
      mainIcon = Icons.emoji_events;
    } else if (allCleared) {
      mainMessage = 'All Stages Cleared!';
      mainColor = Colors.green;
      mainIcon = Icons.check_circle;
    } else {
      mainMessage = 'Challenge Failed';
      mainColor = Colors.orange;
      mainIcon = Icons.info;
    }

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [mainColor.shade400, mainColor.shade700],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(mainIcon, size: 100, color: Colors.white),
                const SizedBox(height: 20),
                Text(
                  mainMessage,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),

                // Stats Card
                Card(
                  elevation: 8,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        const Text(
                          'Summary',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        _buildStatRow(
                          'Total Stages',
                          totalStages.toString(),
                          Icons.list,
                        ),
                        _buildStatRow(
                          'Cleared',
                          results.where((r) => r.cleared).length.toString(),
                          Icons.check_circle,
                          Colors.green,
                        ),
                        _buildStatRow(
                          'Failed',
                          results.where((r) => !r.cleared).length.toString(),
                          Icons.cancel,
                          Colors.red,
                        ),
                        const Divider(height: 30),
                        _buildStatRow(
                          'Total Hints Used',
                          totalHints.toString(),
                          Icons.lightbulb,
                          Colors.amber,
                        ),
                        _buildStatRow(
                          'Total Misses',
                          totalMisses.toString(),
                          Icons.close,
                          Colors.red,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Stage Details
                if (!allCleared) ...[
                  const Text(
                    'Failed Stages:',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...results
                      .where((r) => !r.cleared)
                      .map(
                        (r) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Text(
                            'Stage ${r.stageIndex + 1}',
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  const SizedBox(height: 20),
                ],

                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const StartScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Try Again'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatRow(
    String label,
    String value,
    IconData icon, [
    Color? color,
  ]) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: color ?? Colors.grey),
              const SizedBox(width: 10),
              Text(label, style: const TextStyle(fontSize: 16)),
            ],
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color ?? Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
