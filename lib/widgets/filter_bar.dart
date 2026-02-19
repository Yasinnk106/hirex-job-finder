import 'package:flutter/material.dart';

import '../models/job_model.dart';

class FilterBar extends StatelessWidget {
  const FilterBar({
    super.key,
    required this.locations,
    required this.selectedLocation,
    required this.selectedExperience,
    required this.remoteOnly,
    required this.salaryRange,
    required this.onLocationChanged,
    required this.onExperienceChanged,
    required this.onRemoteChanged,
    required this.onSalaryChanged,
    required this.onReset,
  });

  final List<String> locations;
  final String selectedLocation;
  final ExperienceLevel? selectedExperience;
  final bool remoteOnly;
  final RangeValues salaryRange;

  final ValueChanged<String> onLocationChanged;
  final ValueChanged<ExperienceLevel?> onExperienceChanged;
  final ValueChanged<bool> onRemoteChanged;
  final ValueChanged<RangeValues> onSalaryChanged;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final isNarrow = constraints.maxWidth < 460;
                if (isNarrow) {
                  return Column(
                    children: [
                      _locationDropdown(),
                      const SizedBox(height: 10),
                      _experienceDropdown(),
                    ],
                  );
                }

                return Row(
                  children: [
                    Expanded(child: _locationDropdown()),
                    const SizedBox(width: 10),
                    Expanded(child: _experienceDropdown()),
                  ],
                );
              },
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Remote only'),
              value: remoteOnly,
              onChanged: onRemoteChanged,
            ),
            Text(
              'Salary Range (\$${salaryRange.start.round()}k - \$${salaryRange.end.round()}k)',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            RangeSlider(
              values: salaryRange,
              min: 40,
              max: 260,
              divisions: 22,
              labels: RangeLabels(
                '\$${salaryRange.start.round()}k',
                '\$${salaryRange.end.round()}k',
              ),
              onChanged: onSalaryChanged,
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: onReset,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Reset'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _locationDropdown() {
    return DropdownButtonFormField<String>(
      initialValue: selectedLocation,
      isExpanded: true,
      decoration: const InputDecoration(labelText: 'Location'),
      items: locations
          .map(
            (location) => DropdownMenuItem<String>(
              value: location,
              child: Text(
                location,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          )
          .toList(growable: false),
      onChanged: (value) {
        if (value != null) {
          onLocationChanged(value);
        }
      },
    );
  }

  Widget _experienceDropdown() {
    return DropdownButtonFormField<ExperienceLevel?>(
      initialValue: selectedExperience,
      isExpanded: true,
      decoration: const InputDecoration(labelText: 'Experience'),
      items: const [
        DropdownMenuItem<ExperienceLevel?>(
          value: null,
          child: Text('Any'),
        ),
        DropdownMenuItem<ExperienceLevel?>(
          value: ExperienceLevel.entry,
          child: Text('Entry'),
        ),
        DropdownMenuItem<ExperienceLevel?>(
          value: ExperienceLevel.mid,
          child: Text('Mid'),
        ),
        DropdownMenuItem<ExperienceLevel?>(
          value: ExperienceLevel.senior,
          child: Text('Senior'),
        ),
        DropdownMenuItem<ExperienceLevel?>(
          value: ExperienceLevel.lead,
          child: Text('Lead'),
        ),
      ],
      onChanged: onExperienceChanged,
    );
  }
}
