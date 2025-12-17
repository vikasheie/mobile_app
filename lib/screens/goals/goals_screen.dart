import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class GoalsScreen extends StatefulWidget {
  const GoalsScreen({super.key});

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Goal'),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Lists'),
            Tab(text: 'Set goals'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildListsView(),
          _buildSetGoalsView(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add new goal
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildListsView() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildGoalCard(
          'Reflect for 5 minutes every day',
          'A brief drift inward each day strengthens your inner clarity.',
        ),
        _buildGoalCard(
          'Feeling disconnected from self',
          'Sometimes your mind moves faster than your emotions can follow.',
        ),
        _buildGoalCard(
          'Improve sleep habits',
          'Easing into the night with intention supports deeper rest.',
        ),
      ],
    );
  }

  Widget _buildSetGoalsView() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildGoalTemplate('Practice deep breathing', 'Thrice a week'),
        _buildGoalTemplate('Celebrate small wins', 'Weekly'),
        _buildGoalTemplate('Weekly gratitude challenge', 'Thrice a week'),
      ],
    );
  }

  Widget _buildGoalCard(String title, String description) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.favorite_outline),
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(description, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(7, (index) {
                return Icon(
                  index < 4 ? Icons.check_circle : Icons.circle_outlined,
                  color: index < 4 ? AppColors.success : AppColors.borderLight,
                  size: 20,
                );
              }),
            ),
            const SizedBox(height: 16),
            Center(
              child: TextButton(
                onPressed: () {},
                child: const Text('Start writing'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGoalTemplate(String title, String frequency) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 8),
            Text(frequency, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text('Modify'),
                  ),
                ),
                const SizedBox(width: 12),
                TextButton(
                  onPressed: () {},
                  child: const Text('+ Add goal'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
