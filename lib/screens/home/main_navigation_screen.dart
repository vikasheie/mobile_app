import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import 'home_dashboard.dart';
import '../journal/journal_screen.dart';
import '../explore/explore_screen.dart';
import '../goals/goals_screen.dart';
import '../insights/insights_screen.dart';
import '../journal/journal_entry_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeDashboard(),
    const JournalScreen(),
    const SizedBox(), // Placeholder for Explore (handled by center FAB)
    const GoalsScreen(),
    const InsightsScreen(),
  ];

  void _onItemTapped(int index) {
    if (index == 2) {
      // Center Explore button
      // Keep current index, open explore as modal or navigate
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ExploreScreen(),
        ),
      );
      return;
    }
    setState(() {
      _selectedIndex = index;
    });
  }

  void _openJournalEntry() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const JournalEntryScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      floatingActionButton: FloatingActionButton(
        onPressed: _openJournalEntry,
        child: const Icon(Icons.add, size: 32),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        color: AppColors.cardBackground,
        elevation: 8,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                Icons.home_outlined,
                Icons.home,
                'Home',
                0,
              ),
              _buildNavItem(
                Icons.book_outlined,
                Icons.book,
                'Journals',
                1,
              ),
              const SizedBox(width: 48), // Space for FAB
              _buildNavItem(
                Icons.flag_outlined,
                Icons.flag,
                'Goals',
                3,
              ),
              _buildNavItem(
                Icons.insights_outlined,
                Icons.insights,
                'Insights',
                4,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    IconData icon,
    IconData activeIcon,
    String label,
    int index,
  ) {
    final isSelected = _selectedIndex == index;
    return Expanded(
      child: InkWell(
        onTap: () => _onItemTapped(index),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSelected ? activeIcon : icon,
              color: isSelected ? AppColors.primary : AppColors.textLight,
              size: 26,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: isSelected ? AppColors.primary : AppColors.textLight,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
