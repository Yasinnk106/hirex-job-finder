import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/navigation/app_routes.dart';
import '../../providers/auth_provider.dart';
import '../../providers/theme_provider.dart';

class MeScreen extends StatelessWidget {
  const MeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = themeProvider.themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Me'),
        actions: [
          IconButton(
            onPressed: () =>
                themeProvider.setThemeMode(isDark ? ThemeMode.light : ThemeMode.dark),
            icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  const CircleAvatar(radius: 30, child: Icon(Icons.person_outline)),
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
                        const SizedBox(height: 6),
                        Text(
                          'Open to work • Product & Engineering roles',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _MeMenuTile(
            title: 'Resume Builder',
            icon: Icons.description_outlined,
            onTap: () => Navigator.pushNamed(context, AppRoutes.resumeBuilder),
          ),
          _MeMenuTile(
            title: 'Interview Scheduling',
            icon: Icons.calendar_month_outlined,
            onTap: () => Navigator.pushNamed(context, AppRoutes.interviewScheduling),
          ),
          _MeMenuTile(
            title: 'Career Counseling',
            icon: Icons.support_agent_outlined,
            onTap: () => Navigator.pushNamed(context, AppRoutes.careerCounseling),
          ),
          _MeMenuTile(
            title: 'Skill Assessment',
            icon: Icons.assignment_turned_in_outlined,
            onTap: () => Navigator.pushNamed(context, AppRoutes.skillAssessment),
          ),
          _MeMenuTile(
            title: 'Salary Insights',
            icon: Icons.bar_chart_outlined,
            onTap: () => Navigator.pushNamed(context, AppRoutes.salaryInsights),
          ),
          const SizedBox(height: 14),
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

class _MeMenuTile extends StatelessWidget {
  const _MeMenuTile({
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
