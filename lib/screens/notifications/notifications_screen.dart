import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/feed_provider.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = context.watch<FeedProvider>().notifications;
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final item = items[index];
          final unread = index < 2;
          return Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: unread
                    ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.15)
                    : Theme.of(context).colorScheme.surfaceContainerHighest,
                child: Icon(
                  unread ? Icons.notifications_active_outlined : Icons.notifications_none_rounded,
                  color: unread ? Theme.of(context).colorScheme.primary : null,
                ),
              ),
              title: Text(item['title'] ?? ''),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(item['subtitle'] ?? ''),
              ),
              trailing: Text(item['time'] ?? ''),
            ),
          );
        },
      ),
    );
  }
}
