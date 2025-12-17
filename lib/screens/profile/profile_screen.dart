import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Profile Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 50,
                    backgroundColor: AppColors.lightBlueBackground,
                    child: Icon(Icons.person, size: 50, color: AppColors.primary),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Ella adrina',
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'ellaadrina202@gmail.com',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Profile completed: 80%',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text('Edit'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildSettingsSection(context, 'Account', [
            _buildSettingsTile(context, Icons.person_outline, 'Account', 'ellaadrina202@gmail.com'),
            _buildSettingsTile(context, Icons.notifications_outlined, 'Subscriptions', 'No Active Subscriptions'),
            _buildSettingsTile(context, Icons.upload_outlined, 'Export Journal', 'Archive or PDF'),
            _buildSettingsTile(context, Icons.sync, 'Sync', 'Last updated yesterday'),
            _buildSettingsTile(context, Icons.palette_outlined, 'Theme', 'Select your theme'),
            _buildSettingsTile(context, Icons.emoji_emotions_outlined, 'Style', 'Select your emoji style'),
            _buildSettingsTile(context, Icons.notifications_none, 'Notifications', 'Manage your reminders'),
          ]),
          const SizedBox(height: 24),
          Text(
            'Myndrrift',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          const SizedBox(height: 16),
          _buildSettingsSection(context, null, [
            _buildSettingsTile(context, Icons.info_outline, 'What\'s Myndrrift', ''),
            _buildSettingsTile(context, Icons.share_outlined, 'Share Myndrrift', ''),
            _buildSettingsTile(context, Icons.description_outlined, 'Terms of use', ''),
          ]),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context, String? title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Text(
            title,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
        ],
        ...children,
      ],
    );
  }

  Widget _buildSettingsTile(BuildContext context, IconData icon, String title, String subtitle) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title),
        subtitle: subtitle.isNotEmpty ? Text(subtitle) : null,
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }
}
