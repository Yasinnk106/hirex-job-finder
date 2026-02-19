import 'package:flutter/material.dart';

import '../../core/navigation/app_routes.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Insights Dashboard')),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.1,
        children: [
          _InsightTile(
            title: 'Salary Insights',
            icon: Icons.payments_outlined,
            color: Colors.blue,
            onTap: () => Navigator.pushNamed(context, AppRoutes.salaryInsights),
          ),
          _InsightTile(
            title: 'Predictive Hiring',
            icon: Icons.analytics_outlined,
            color: Colors.teal,
            onTap: () => Navigator.pushNamed(context, AppRoutes.predictiveAnalytics),
          ),
          _InsightTile(
            title: 'Labor Market',
            icon: Icons.public_outlined,
            color: Colors.orange,
            onTap: () => Navigator.pushNamed(context, AppRoutes.laborMarket),
          ),
          _InsightTile(
            title: 'Workforce Planning',
            icon: Icons.groups_3_outlined,
            color: Colors.indigo,
            onTap: () => Navigator.pushNamed(context, AppRoutes.workforcePlanning),
          ),
        ],
      ),
    );
  }
}

class _InsightTile extends StatelessWidget {
  const _InsightTile({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color.withValues(alpha: 0.22),
              color.withValues(alpha: 0.08),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: color.withValues(alpha: 0.2),
                child: Icon(icon, color: color),
              ),
              const Spacer(),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
