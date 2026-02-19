import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/navigation/app_routes.dart';
import '../../core/utils/responsive.dart';
import '../../models/feed_post_model.dart';
import '../../models/job_model.dart';
import '../../providers/feed_provider.dart';
import '../../providers/job_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = Responsive.horizontalPadding(context);
    final feed = context.watch<FeedProvider>();
    final jobs = context.watch<JobProvider>().aiMatches.take(3).toList(growable: false);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 64,
        title: Row(
          children: [
            const CircleAvatar(radius: 17, child: Icon(Icons.person, size: 18)),
            const SizedBox(width: 10),
            Expanded(
              child: GestureDetector(
                onTap: () {},
                child: Container(
                  height: 38,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.search, size: 18),
                      SizedBox(width: 8),
                      Text('Search'),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.careerCounseling),
            icon: const Icon(Icons.chat_bubble_outline_rounded),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => context.read<JobProvider>().loadJobs(),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(spacing, 10, spacing, 28),
          children: [
            _PostComposerCard(
              onPostTap: () {},
              onPhotoTap: () {},
              onJobTap: () => Navigator.pushNamed(context, AppRoutes.oneClickApply),
              onArticleTap: () => Navigator.pushNamed(context, AppRoutes.resumeBuilder),
            ),
            const SizedBox(height: 10),
            ...feed.posts.map(
              (post) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _FeedPostCard(
                  post: post,
                  onLikeTap: () => feed.toggleLike(post.id),
                ),
              ),
            ),
            const SizedBox(height: 8),
            _SectionHeader(
              title: 'Top job matches for you',
              actionLabel: 'See all',
              onTap: () => context.read<JobProvider>().resetFilters(),
            ),
            const SizedBox(height: 8),
            if (jobs.isEmpty)
              const _EmptyFeedCard(
                title: 'No job matches yet',
                subtitle: 'Complete your profile to unlock personalized opportunities.',
              )
            else
              ...jobs.map((job) => _MiniJobCard(job: job)),
            const SizedBox(height: 8),
            _SectionHeader(
              title: 'Grow your network',
              actionLabel: 'My Network',
              onTap: () {},
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    ...feed.connectionSuggestions.take(2).map((person) {
                      final name = person['name'] ?? '';
                      final connected = feed.isConnected(name);
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const CircleAvatar(child: Icon(Icons.person_outline)),
                        title: Text(name),
                        subtitle: Text(person['role'] ?? ''),
                        trailing: connected
                            ? const Chip(label: Text('Connected'))
                            : OutlinedButton(
                                onPressed: () => feed.connect(name),
                                child: const Text('Connect'),
                              ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PostComposerCard extends StatelessWidget {
  const _PostComposerCard({
    required this.onPostTap,
    required this.onPhotoTap,
    required this.onJobTap,
    required this.onArticleTap,
  });

  final VoidCallback onPostTap;
  final VoidCallback onPhotoTap;
  final VoidCallback onJobTap;
  final VoidCallback onArticleTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(radius: 18, child: Icon(Icons.person_outline)),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: onPostTap,
                    style: OutlinedButton.styleFrom(alignment: Alignment.centerLeft),
                    child: const Text('Start a post'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _ComposerAction(
                  icon: Icons.image_outlined,
                  label: 'Photo',
                  color: Colors.blue.shade700,
                  onTap: onPhotoTap,
                ),
                _ComposerAction(
                  icon: Icons.work_outline_rounded,
                  label: 'Job',
                  color: Colors.deepPurple,
                  onTap: onJobTap,
                ),
                _ComposerAction(
                  icon: Icons.article_outlined,
                  label: 'Write',
                  color: Colors.orange.shade700,
                  onTap: onArticleTap,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ComposerAction extends StatelessWidget {
  const _ComposerAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onTap,
      icon: Icon(icon, color: color, size: 20),
      label: Text(label),
    );
  }
}

class _FeedPostCard extends StatelessWidget {
  const _FeedPostCard({
    required this.post,
    required this.onLikeTap,
  });

  final FeedPostModel post;
  final VoidCallback onLikeTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(radius: 18, child: Icon(Icons.person_outline)),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              post.authorName,
                              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (post.isPromoted)
                            const Chip(
                              label: Text('Promoted'),
                              visualDensity: VisualDensity.compact,
                              side: BorderSide.none,
                            ),
                        ],
                      ),
                      Text(
                        '${post.authorRole} • ${post.timeAgo}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(post.content),
            const SizedBox(height: 10),
            Row(
              children: [
                Text(
                  '${post.likes} likes',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                const SizedBox(width: 10),
                Text(
                  '${post.comments} comments',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                const SizedBox(width: 10),
                Text(
                  '${post.reposts} reposts',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ],
            ),
            const Divider(height: 18),
            Row(
              children: [
                Expanded(
                  child: _FeedActionButton(
                    icon: Icons.thumb_up_alt_outlined,
                    label: 'Like',
                    onTap: onLikeTap,
                  ),
                ),
                Expanded(
                  child: _FeedActionButton(
                    icon: Icons.chat_bubble_outline_rounded,
                    label: 'Comment',
                    onTap: () {},
                  ),
                ),
                Expanded(
                  child: _FeedActionButton(
                    icon: Icons.repeat_rounded,
                    label: 'Repost',
                    onTap: () {},
                  ),
                ),
                Expanded(
                  child: _FeedActionButton(
                    icon: Icons.send_outlined,
                    label: 'Send',
                    onTap: () {},
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FeedActionButton extends StatelessWidget {
  const _FeedActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        minimumSize: const Size(0, 36),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        visualDensity: VisualDensity.compact,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 17),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.onTap,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        TextButton(onPressed: onTap, child: Text(actionLabel)),
      ],
    );
  }
}

class _MiniJobCard extends StatelessWidget {
  const _MiniJobCard({
    required this.job,
  });

  final JobModel job;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.12),
              child: Icon(Icons.work_outline_rounded, color: Theme.of(context).colorScheme.primary),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    job.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  Text(
                    '${job.company} • ${job.location}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '${job.matchScore}% match',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.oneClickApply),
              child: const Text('Apply'),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyFeedCard extends StatelessWidget {
  const _EmptyFeedCard({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(
              Icons.auto_awesome_outlined,
              size: 28,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
