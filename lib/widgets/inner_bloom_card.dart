import 'package:flutter/material.dart';

class InnerBloomCard extends StatelessWidget {
  const InnerBloomCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Title
          const Text(
            'Inner Bloom',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),

          // Subtitle
          const Text(
            'Each reflection waters a seed of growth.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.black54,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 20),

          // Progress icons
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildProgressIcon(Icons.spa_outlined, const Color(0xFF80C9E8), true),
              const SizedBox(width: 12),
              _buildProgressIcon(Icons.local_florist_outlined, const Color(0xFF80C9E8), true),
              const SizedBox(width: 12),
              _buildProgressIcon(Icons.eco_outlined, const Color(0xFFB8D8E8), false),
              const SizedBox(width: 12),
              _buildProgressIcon(Icons.park_outlined, const Color(0xFFB8D8E8), false),
              const SizedBox(width: 12),
              _buildProgressIcon(Icons.forest_outlined, const Color(0xFFB8D8E8), false),
            ],
          ),
          const SizedBox(height: 16),

          // Progress text
          const Text(
            '3 More Entries to Unlock',
            style: TextStyle(
              fontSize: 13,
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 16),

          // Bullet insights
          _buildBulletPoint('You\'ve had 3 entries, and today marks your 3rd day.'),
          const SizedBox(height: 8),
          _buildBulletPoint('Your best streak is 66% more calm words and fewer stressed phrases.'),
          const SizedBox(height: 8),
          _buildBulletPoint('You\'re starting to express gratitude more naturally - your inner growth is steady and real.'),
          const SizedBox(height: 20),

          // Action buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    // Handle later action
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF0080D0),
                    side: const BorderSide(color: Color(0xFF0080D0)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text(
                    'Later',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    // Navigate to insights screen
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF0080D0),
                    side: const BorderSide(color: Color(0xFF0080D0)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text(
                    'See your growth',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressIcon(IconData icon, Color color, bool isActive) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        icon,
        size: 28,
        color: color,
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 6),
          child: Icon(
            Icons.circle,
            size: 6,
            color: Colors.black54,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black54,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
