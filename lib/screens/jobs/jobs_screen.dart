import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/navigation/app_routes.dart';
import '../../core/utils/responsive.dart';
import '../../models/job_model.dart';
import '../../providers/job_provider.dart';
import '../../widgets/filter_bar.dart';
import '../../widgets/job_card.dart';

class JobsScreen extends StatefulWidget {
  const JobsScreen({super.key});

  @override
  State<JobsScreen> createState() => _JobsScreenState();
}

class _JobsScreenState extends State<JobsScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _apply(JobModel job) async {
    final provider = context.read<JobProvider>();
    final ok = await provider.applyToJob(job.id);
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok ? 'Applied to ${job.title}' : 'Application failed'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final spacing = Responsive.horizontalPadding(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Jobs'),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.skillGap),
            icon: const Icon(Icons.auto_graph_rounded),
          ),
          IconButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.resumeBuilder),
            icon: const Icon(Icons.description_outlined),
          ),
        ],
      ),
      body: Consumer<JobProvider>(
        builder: (context, provider, _) {
          final aiJobs = provider.aiMatches.take(6).toList(growable: false);
          final allJobs = provider.filteredJobs;

          return RefreshIndicator(
            onRefresh: provider.loadJobs,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(spacing, 4, spacing, 32),
              children: [
                TextField(
                  controller: _searchController,
                  textInputAction: TextInputAction.search,
                  onChanged: provider.updateSearchQuery,
                  decoration: const InputDecoration(
                    hintText: 'Search jobs by title, company, skill...',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                ),
                const SizedBox(height: 12),
                FilterBar(
                  locations: provider.locations,
                  selectedLocation: provider.selectedLocation,
                  selectedExperience: provider.selectedExperience,
                  remoteOnly: provider.remoteOnly,
                  salaryRange: provider.salaryRange,
                  onLocationChanged: provider.updateLocation,
                  onExperienceChanged: provider.updateExperience,
                  onRemoteChanged: provider.updateRemoteOnly,
                  onSalaryChanged: provider.updateSalaryRange,
                  onReset: provider.resetFilters,
                ),
                const SizedBox(height: 18),
                _SectionTitle(
                  title: 'Top Picks For You',
                  action: Text(
                    '${aiJobs.length} matches',
                    style: theme.textTheme.labelLarge,
                  ),
                ),
                if (provider.isLoading && allJobs.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 28),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (aiJobs.isEmpty)
                  const _EmptyJobsCard(
                    title: 'No AI matches yet',
                    subtitle: 'Add more profile details for better recommendations.',
                  )
                else
                  ...aiJobs.map(
                    (job) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: JobCard(
                        job: job,
                        onSaveTap: () => provider.toggleSaved(job.id),
                        onApplyTap: () => _apply(job),
                      ),
                    ),
                  ),
                const SizedBox(height: 12),
                _SectionTitle(
                  title: 'All Jobs',
                  action: Text('${allJobs.length} roles', style: theme.textTheme.labelLarge),
                ),
                if (allJobs.isEmpty)
                  _EmptyJobsCard(
                    title: 'No jobs found',
                    subtitle: 'Try adjusting your filters.',
                    onTap: provider.resetFilters,
                  )
                else
                  ...allJobs.take(12).map(
                        (job) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: JobCard(
                            job: job,
                            onSaveTap: () => provider.toggleSaved(job.id),
                            onApplyTap: () => _apply(job),
                          ),
                        ),
                      ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.action});

  final String title;
  final Widget action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const Spacer(),
          action,
        ],
      ),
    );
  }
}

class _EmptyJobsCard extends StatelessWidget {
  const _EmptyJobsCard({
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 34,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            if (onTap != null) ...[
              const SizedBox(height: 10),
              FilledButton.tonal(
                onPressed: onTap,
                child: const Text('Reset Filters'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
