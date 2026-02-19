import 'package:flutter/material.dart';

import '../models/job_model.dart';

class JobCard extends StatelessWidget {
  const JobCard({
    super.key,
    required this.job,
    required this.onSaveTap,
    required this.onApplyTap,
    this.compact = false,
  });

  final JobModel job;
  final VoidCallback onSaveTap;
  final VoidCallback onApplyTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        job.title,
                        maxLines: compact ? 1 : 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    IconButton(
                      onPressed: onSaveTap,
                      icon: Icon(
                        job.isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                        color: job.isSaved ? theme.colorScheme.primary : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Text(
                      job.company,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(Icons.star_rounded, size: 16, color: Colors.amber.shade700),
                    const SizedBox(width: 2),
                    Text(job.companyRating.toStringAsFixed(1)),
                  ],
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _MetaChip(icon: Icons.location_on_outlined, text: job.location),
                    _MetaChip(icon: Icons.attach_money_rounded, text: job.salaryText),
                    if (!compact) _MetaChip(icon: Icons.work_outline_rounded, text: job.experienceLabel),
                    if (!compact) _MetaChip(icon: Icons.business_center_outlined, text: job.jobTypeLabel),
                    if (!compact && job.isRemote)
                      const _MetaChip(icon: Icons.home_work_outlined, text: 'Remote'),
                    if (job.isAIMatch)
                      _MetaChip(
                        icon: Icons.auto_awesome_outlined,
                        text: '${job.matchScore}% Match',
                        color: Theme.of(context).colorScheme.tertiaryContainer,
                      ),
                  ],
                ),
                if (!compact) ...[
                  const SizedBox(height: 10),
                  Text(
                    job.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 10),
                ] else
                  const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: job.skills
                            .take(compact ? 1 : 3)
                            .map(
                              (skill) => Chip(
                                label: Text(skill),
                                visualDensity: VisualDensity.compact,
                                side: BorderSide.none,
                              ),
                            )
                            .toList(growable: false),
                      ),
                    ),
                    const SizedBox(width: 10),
                    if (compact)
                      FilledButton(
                        onPressed: onApplyTap,
                        child: const Text('Apply'),
                      )
                    else
                      FilledButton.icon(
                        onPressed: onApplyTap,
                        icon: const Icon(Icons.send_rounded, size: 18),
                        label: const Text('Apply'),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({
    required this.icon,
    required this.text,
    this.color,
  });

  final IconData icon;
  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final chipColor = color ?? Theme.of(context).colorScheme.surfaceContainerHighest;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: chipColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15),
          const SizedBox(width: 4),
          Text(text),
        ],
      ),
    );
  }
}
