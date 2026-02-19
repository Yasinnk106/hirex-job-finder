import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/navigation/app_routes.dart';
import '../../providers/auth_provider.dart';
import '../../providers/theme_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final theme = context.watch<ThemeProvider>();
    final isDark = theme.themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const CircleAvatar(radius: 28, child: Icon(Icons.person_rounded)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          auth.userName,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        Text(auth.userEmail),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: SwitchListTile(
              title: const Text('Dark Mode'),
              subtitle: const Text('Toggle app appearance'),
              value: isDark,
              onChanged: (value) => theme.setThemeMode(value ? ThemeMode.dark : ThemeMode.light),
            ),
          ),
          const SizedBox(height: 12),
          _MenuTile(
            title: 'Resume Builder',
            icon: Icons.description_outlined,
            onTap: () => Navigator.pushNamed(context, AppRoutes.resumeBuilder),
          ),
          _MenuTile(
            title: 'Company Reviews',
            icon: Icons.rate_review_outlined,
            onTap: () => Navigator.pushNamed(context, AppRoutes.companyReviews),
          ),
          _MenuTile(
            title: 'Skill Assessment',
            icon: Icons.assignment_turned_in_outlined,
            onTap: () => Navigator.pushNamed(context, AppRoutes.skillAssessment),
          ),
          _MenuTile(
            title: 'Video Interview',
            icon: Icons.video_camera_front_outlined,
            onTap: () => Navigator.pushNamed(context, AppRoutes.videoInterview),
          ),
          _MenuTile(
            title: 'Background Check API',
            icon: Icons.verified_user_outlined,
            onTap: () => Navigator.pushNamed(context, AppRoutes.backgroundCheck),
          ),
          _MenuTile(
            title: 'Talent Pool Dashboard',
            icon: Icons.people_alt_outlined,
            onTap: () => Navigator.pushNamed(context, AppRoutes.talentPool),
          ),
          const SizedBox(height: 20),
          FilledButton.tonalIcon(
            onPressed: () => context.read<AuthProvider>().signOut(),
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    );
  }
}
