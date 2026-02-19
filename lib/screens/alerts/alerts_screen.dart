import 'package:flutter/material.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  bool aiMatches = true;
  bool salaryUpdates = true;
  bool remoteOnly = false;
  bool interviewReminders = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Job Alerts')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _alertTile(
            context,
            title: 'AI Match Alerts',
            subtitle: 'Notify when high match score jobs are posted',
            value: aiMatches,
            onChanged: (v) => setState(() => aiMatches = v),
          ),
          _alertTile(
            context,
            title: 'Salary Insight Alerts',
            subtitle: 'Get notifications for salary shifts in your target role',
            value: salaryUpdates,
            onChanged: (v) => setState(() => salaryUpdates = v),
          ),
          _alertTile(
            context,
            title: 'Remote Job Alerts',
            subtitle: 'Only push remote and hybrid opportunities',
            value: remoteOnly,
            onChanged: (v) => setState(() => remoteOnly = v),
          ),
          _alertTile(
            context,
            title: 'Interview Reminders',
            subtitle: 'Interview schedules and preparation reminders',
            value: interviewReminders,
            onChanged: (v) => setState(() => interviewReminders = v),
          ),
        ],
      ),
    );
  }

  Widget _alertTile(
    BuildContext context, {
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: SwitchListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}
