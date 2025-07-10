
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class GoalsPage extends StatelessWidget {
  const GoalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Goals'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildGoalItem(
            context,
            icon: '✈️',
            title: 'Travel & Vacation',
            saved: 810,
            goal: 1500,
            progress: 0.54,
          ),
          _buildGoalItem(
            context,
            icon: '🏥',
            title: 'Emergency Fund',
            saved: 1200,
            goal: 2000,
            progress: 0.60,
          ),
          _buildGoalItem(
            context,
            icon: '🏠',
            title: 'Home Purchase',
            saved: 4400,
            goal: 20000,
            progress: 0.22,
          ),
          _buildGoalItem(
            context,
            icon: '🚗',
            title: 'Buying a Car',
            saved: 5100,
            goal: 10000,
            progress: 0.51,
          ),
        ].animate(interval: 100.ms).fade(duration: 300.ms).slideY(begin: 0.5, end: 0.0),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildGoalItem(
    BuildContext context,
    {
    required String icon,
    required String title,
    required double saved,
    required double goal,
    required double progress,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      elevation: 4.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Text(icon, style: const TextStyle(fontSize: 32)),
            const SizedBox(width: 16.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    '\$${saved.toInt()} / \$${goal.toInt()}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8.0),
                  LinearPercentIndicator(
                    percent: progress,
                    lineHeight: 8.0,
                    barRadius: const Radius.circular(4.0),
                    progressColor: Theme.of(context).primaryColor,
                    backgroundColor: Colors.grey.shade300,
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.more_vert),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
