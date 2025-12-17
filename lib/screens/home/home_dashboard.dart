import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/app_colors.dart';
import '../../widgets/home/calendar_week_view.dart';
import '../../widgets/home/mood_check_widget.dart';
import '../../widgets/home/quote_widget.dart';
import '../../widgets/home/reflection_cards.dart';
import '../../widgets/home/gentle_nudges_widget.dart';
import '../../widgets/home/inner_bloom_widget.dart';
import '../../widgets/home/todays_goals_widget.dart';
import '../profile/profile_screen.dart';

class HomeDashboard extends StatelessWidget {
  const HomeDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Logo
                    const Icon(
                      Icons.auto_awesome,
                      color: AppColors.primary,
                      size: 32,
                    ),
                    // Greeting and Date
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'Hello Ella,',
                              style:
                                  Theme.of(context).textTheme.displaySmall,
                            ),
                            Text(
                              DateFormat('E, MMM d').format(DateTime.now()),
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Profile icon
                    IconButton(
                      icon: const CircleAvatar(
                        backgroundColor: AppColors.lightBlueBackground,
                        child: Icon(Icons.person, color: AppColors.primary),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProfileScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            // Calendar Week View
            const SliverToBoxAdapter(
              child: CalendarWeekView(),
            ),
            // Mood Check Widget
            const SliverToBoxAdapter(
              child: MoodCheckWidget(),
            ),
            // Today's Quote
            const SliverToBoxAdapter(
              child: QuoteWidget(),
            ),
            // Reflection Cards
            const SliverToBoxAdapter(
              child: ReflectionCards(),
            ),
            // Gentle Nudges
            const SliverToBoxAdapter(
              child: GentleNudgesWidget(),
            ),
            // Inner Bloom
            const SliverToBoxAdapter(
              child: InnerBloomWidget(),
            ),
            // Today's Goals
            const SliverToBoxAdapter(
              child: TodaysGoalsWidget(),
            ),
            // Bottom padding
            const SliverToBoxAdapter(
              child: SizedBox(height: 100),
            ),
          ],
        ),
      ),
    );
  }
}
