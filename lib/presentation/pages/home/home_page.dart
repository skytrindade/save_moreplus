import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:shimmer/shimmer.dart';
import 'package:percent_indicator/percent_indicator.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final PageController pageController = PageController(viewportFraction: 0.8);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _Header(),
              const _FinancialOverview(),
              const _SavingsGoalsTitle(),
              _SavingsGoals(pageController: pageController),
              _PageIndicator(pageController: pageController),
              const _QuickActions(),
            ].animate(interval: 100.ms).fade(duration: 300.ms).slideY(begin: 0.5, end: 0.0),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome Back! 👋',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Text(
                'John Doe',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class _FinancialOverview extends StatelessWidget {
  const _FinancialOverview();

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.0)),
      elevation: 8.0,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.0),
          gradient: LinearGradient(
            colors: [Colors.blue.shade300, Colors.purple.shade300],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Shimmer.fromColors(
                baseColor: Colors.white,
                highlightColor: Colors.grey.shade300,
                child: Text(
                  'Total Balance',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(color: Colors.white70),
                ),
              ),
              const SizedBox(height: 8.0),
              Text(
                '\$15,300.00',
                style: Theme.of(context)
                    .textTheme
                    .headlineLarge
                    ?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
              ).animate().fade(delay: 200.ms),
              const SizedBox(height: 24.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildInfoItem(
                    context,
                    icon: Icons.savings_rounded,
                    title: 'Monthly Savings',
                    amount: '\$1,200',
                  ),
                  _buildInfoItem(
                    context,
                    icon: Icons.track_changes_rounded,
                    title: 'Goals Progress',
                    amount: '54%',
                  ),
                ],
              ).animate().fade(delay: 400.ms).slideY(begin: 0.5, end: 0.0),
            ],
          ),
        ),
      ),
    ).animate().fade(duration: 300.ms).slideY(begin: 0.5, end: 0.0);
  }

  Widget _buildInfoItem(
    BuildContext context,
    {
    required IconData icon,
    required String title,
    required String amount,
  }) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 28),
        const SizedBox(width: 8.0),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: Colors.white70),
            ),
            Text(
              amount,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }
}

class _SavingsGoalsTitle extends StatelessWidget {
  const _SavingsGoalsTitle();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Text(
        'Your Savings Goals',
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }
}

class _SavingsGoals extends StatelessWidget {
  const _SavingsGoals({required this.pageController});

  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: PageView(
        controller: pageController,
        children: [
          _buildGoalCard(
            context,
            title: 'Travel & Vacation',
            icon: '✈️',
            saved: 810,
            goal: 1500,
            progress: 0.54,
            gradientColors: [const Color(0xFFFFAA8D), const Color(0xFFB4E0E0)],
          ),
          _buildGoalCard(
            context,
            title: 'Emergency Fund',
            icon: '🏥',
            saved: 1200,
            goal: 2000,
            progress: 0.60,
            gradientColors: [const Color(0xFFB4E0E0), const Color(0xFF78C1F3)],
          ),
          _buildGoalCard(
            context,
            title: 'Home Purchase',
            icon: '🏠',
            saved: 4400,
            goal: 20000,
            progress: 0.22,
            gradientColors: [const Color(0xFF78C1F3), const Color(0xFFF7F7F7)],
          ),
          _buildGoalCard(
            context,
            title: 'Buying a Car',
            icon: '🚗',
            saved: 5100,
            goal: 10000,
            progress: 0.51,
            gradientColors: [const Color(0xFFF7F7F7), const Color(0xFFFFAA8D)],
          ),
        ],
      ),
    );
  }

  Widget _buildGoalCard(
    BuildContext context, {
    required String title,
    required String icon,
    required double saved,
    required double goal,
    required double progress,
    required List<Color> gradientColors,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.0)),
      elevation: 6.0,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.0),
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(icon, style: const TextStyle(fontSize: 40)),
                  CircularPercentIndicator(
                    radius: 30.0,
                    lineWidth: 8.0,
                    percent: progress,
                    center: Text(
                      '${(progress * 100).toInt()}%',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    progressColor: Colors.white,
                    backgroundColor: Colors.white.withOpacity(0.3),
                  ).animate().fade(delay: 200.ms).scale(),
                ],
              ),
              const Spacer(),
              Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(color: Colors.black, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4.0),
              Text(
                '\${saved.toInt()} / \${goal.toInt()}',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: Colors.black54),
              ),
            ],
          ),
        ),
      ),
    ).animate().fade(duration: 300.ms).slideX(begin: 0.5, end: 0.0);
  }
}

class _PageIndicator extends StatelessWidget {
  const _PageIndicator({required this.pageController});

  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SmoothPageIndicator(
        controller: pageController,
        count: 4,
        effect: const WormEffect(
          dotHeight: 8.0,
          dotWidth: 8.0,
          activeDotColor: Colors.blue,
        ),
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Actions',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildActionChip('Add Savings', '💰', '#10B981'),
              _buildActionChip('Withdraw', '💸', '#EF4444'),
              _buildActionChip('Create Goal', '🎯', '#8B5CF6'),
              _buildActionChip('Analytics', '📊', '#06B6D4'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionChip(String title, String icon, String color) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: Color(int.parse(color.substring(1, 7), radix: 16) + 0xFF000000),
          child: Text(icon, style: const TextStyle(fontSize: 24)),
        ),
        const SizedBox(height: 8.0),
        Text(title),
      ],
    );
  }
}