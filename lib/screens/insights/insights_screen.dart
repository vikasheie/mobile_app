import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class InsightsScreen extends StatefulWidget {
  const InsightsScreen({super.key});

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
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
        title: const Text('Insights'),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Daily'),
            Tab(text: 'Weekly'),
            Tab(text: 'Monthly'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildDailyView(),
          _buildWeeklyView(),
          _buildMonthlyView(),
        ],
      ),
    );
  }

  Widget _buildDailyView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Today', style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 16),
          _buildEntryCard('Feeling grateful for today', 'Happy, Overwhelmed'),
          _buildEntryCard('Morning Reflection', 'Confused, Calm'),
          const SizedBox(height: 24),
          Text('Yesterday', style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 16),
          _buildEntryCard('Evening reflection', 'Balance, Reset'),
        ],
      ),
    );
  }

  Widget _buildWeeklyView() {
    return Center(
      child: Text('Weekly insights coming soon', style: Theme.of(context).textTheme.bodyLarge),
    );
  }

  Widget _buildMonthlyView() {
    return Center(
      child: Text('Monthly insights coming soon', style: Theme.of(context).textTheme.bodyLarge),
    );
  }

  Widget _buildEntryCard(String title, String mood) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(mood),
        trailing: const Icon(Icons.sentiment_satisfied_alt, color: AppColors.primary),
      ),
    );
  }
}
