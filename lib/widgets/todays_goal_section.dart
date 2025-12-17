import 'package:flutter/material.dart';

class TodaysGoalSection extends StatelessWidget {
  const TodaysGoalSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Today's Goal",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              TextButton(
                onPressed: () {
                  // Navigate to full goals list
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(50, 30),
                ),
                child: const Text(
                  'See All',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF0080D0),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Goal items
        _buildGoalItem(
          icon: Icons.article_outlined,
          title: 'Gratitude Journal',
          subtitle: 'Add your writing',
          isCompleted: false,
          onTap: () {},
        ),
        const SizedBox(height: 12),
        _buildGoalItem(
          icon: Icons.article_outlined,
          title: "Response to today's question",
          subtitle: 'Add your writing',
          isCompleted: true,
          onTap: () {},
        ),
        const SizedBox(height: 12),
        _buildGoalItem(
          icon: Icons.article_outlined,
          title: 'Morning Thoughts',
          subtitle: 'Add your writing',
          isCompleted: false,
          onTap: () {},
        ),
        const SizedBox(height: 12),
        _buildGoalItem(
          icon: Icons.article_outlined,
          title: 'Evening Thoughts',
          subtitle: 'Add your writing',
          isCompleted: false,
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildGoalItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isCompleted,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                size: 24,
                color: Colors.black87,
              ),
            ),
            const SizedBox(width: 14),

            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black45,
                    ),
                  ),
                ],
              ),
            ),

            // Completion indicator
            Icon(
              isCompleted ? Icons.check_circle : Icons.circle_outlined,
              size: 24,
              color: isCompleted ? const Color(0xFF4CAF50) : Colors.grey.shade300,
            ),
          ],
        ),
      ),
    );
  }
}
