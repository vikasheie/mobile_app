import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> with SingleTickerProviderStateMixin {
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
        title: const Text('Explore'),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Guides'),
            Tab(text: 'Prompts'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildGuidesView(),
          _buildPromptsView(),
        ],
      ),
    );
  }

  Widget _buildGuidesView() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Text('Recommended', style: Theme.of(context).textTheme.displaySmall),
        const SizedBox(height: 16),
        _buildGuideCard('Guided Meditation'),
        _buildGuideCard('Unique takes on life'),
        _buildGuideCard('A guide to being still'),
      ],
    );
  }

  Widget _buildPromptsView() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Text('Morning', style: Theme.of(context).textTheme.displaySmall),
        const SizedBox(height: 16),
        _buildPromptCard('What is one thing I am grateful for this morning?'),
        _buildPromptCard('What is one intention I want to set for today?'),
        const SizedBox(height: 24),
        Text('Evening', style: Theme.of(context).textTheme.displaySmall),
        const SizedBox(height: 16),
        _buildPromptCard('What went well today?'),
        _buildPromptCard('How did I feel throughout the day?'),
      ],
    );
  }

  Widget _buildGuideCard(String title) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 150,
            decoration: BoxDecoration(
              color: AppColors.lightBlueBackground,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: const Center(
              child: Icon(Icons.self_improvement, size: 64, color: AppColors.primary),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              title,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPromptCard(String prompt) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(prompt),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }
}
