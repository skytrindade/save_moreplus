import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:get/get.dart';
import 'package:save_more/app/routes/route_names.dart';
import 'package:save_more/presentation/models/goal.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Goal> _goals = [
    Goal(
      title: 'Travel & Vacation',
      currentAmount: 13500,
      totalAmount: 25000,
      icon: '🏖️',
      color: Colors.blue,
    ),
    Goal(
      title: 'Emergency Fund',
      currentAmount: 8000,
      totalAmount: 10000,
      icon: '🚨',
      color: Colors.red,
    ),
    Goal(
      title: 'Home Purchase',
      currentAmount: 175000,
      totalAmount: 250000,
      icon: '🏠',
      color: Colors.green,
    ),
    Goal(
      title: 'Buying a Car',
      currentAmount: 36500,
      totalAmount: 75000,
      icon: '🚗',
      color: Colors.blue.shade800,
    ),
    Goal(
      title: 'Education',
      currentAmount: 25000,
      totalAmount: 40000,
      icon: '🎓',
      color: Colors.orange,
    ),
    Goal(
      title: 'Retirement',
      currentAmount: 80000,
      totalAmount: 100000,
      icon: '🔥',
      color: Colors.purple,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            onTap: () {
              Get.toNamed(RouteNames.profile);
            },
            child: const CircleAvatar(
              backgroundImage: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT7csvPWMdfAHEAnhIRTdJKCK5SPK4cHfskow&s'),
            ),
          ),
        ),
        title: const Text('Trezo', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: SizedBox(
              width: 100,
              child: ElevatedButton.icon(
                onPressed: () {
                  Get.toNamed(RouteNames.pro);
                },
                icon: const Icon(Icons.star),
                label: const Text('PRO'),
              ),
            ),
          ),
        ],
      ),
      body: _goals.isEmpty
          ? const _EmptyGoals()
          : GridView.builder(
              padding: const EdgeInsets.all(16.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16.0,
                mainAxisSpacing: 16.0,
                childAspectRatio: 0.8,
              ),
              itemCount: _goals.length,
              itemBuilder: (context, index) {
                return _buildGoalCard(_goals[index]);
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.sort),
              label: const Text('Sort'),
            ),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.filter_list),
              label: const Text('Filter'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGoalCard(Goal goal) {
    final percent = goal.currentAmount / goal.totalAmount;
    return GestureDetector(
      onTap: () {
        Get.toNamed(RouteNames.goalDetails, arguments: goal);
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularPercentIndicator(
                radius: 45.0,
                lineWidth: 8.0,
                percent: percent,
                center: Text(goal.icon, style: const TextStyle(fontSize: 30)),
                progressColor: goal.color,
                backgroundColor: Colors.grey.shade200,
                circularStrokeCap: CircularStrokeCap.round,
              ),
              const SizedBox(height: 10),
              Text(goal.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Text('\$${goal.currentAmount.toStringAsFixed(0)} / \$${goal.totalAmount.toStringAsFixed(0)}'),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyGoals extends StatelessWidget {
  const _EmptyGoals();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.inbox, size: 80, color: Colors.grey),
          const SizedBox(height: 20),
          Text(
            'No goals yet!',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 10),
          const Text('Tap the + button to add your first goal.'),
        ],
      ),
    );
  }
}