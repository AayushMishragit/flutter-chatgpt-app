//filters ofr the ststus 

import 'package:flutter/material.dart';

import '../models/app_model.dart';

class AlertFilters extends StatelessWidget {
  final List<AppModel> apps;
  final String? selectedAppId;
  final String selectedSeverity;
  final String selectedStatus;
  final ValueChanged<String?> onAppChanged;
  final ValueChanged<String> onSeverityChanged;
  final ValueChanged<String> onStatusChanged;
  final VoidCallback onClear;

  const AlertFilters({
    super.key,
    required this.apps,
    required this.selectedAppId,
    required this.selectedSeverity,
    required this.selectedStatus,
    required this.onAppChanged,
    required this.onSeverityChanged,
    required this.onStatusChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        SizedBox(
          width: 190,
          child: DropdownButtonFormField<String?>(
            initialValue: selectedAppId,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Application',
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
            ),
            items: [
              const DropdownMenuItem<String?>(
                value: null,
                child: Text('All applications'),
              ),
              ...apps.map(
                (app) => DropdownMenuItem<String?>(
                  value: app.id,
                  child: Text(
                    '${app.name} (${app.platform})',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
            onChanged: onAppChanged,
          ),
        ),
        SizedBox(
          width: 145,
          child: DropdownButtonFormField<String>(
            initialValue: selectedSeverity,
            decoration: const InputDecoration(
              labelText: 'Severity',
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
            ),
            items: ['All', 'High', 'Medium', 'Low']
                .map(
                  (value) => DropdownMenuItem(
                    value: value,
                    child: Text(value),
                  ),
                )
                .toList(),
            onChanged: (value) {
              if (value != null) onSeverityChanged(value);
            },
          ),
        ),
        SizedBox(
          width: 145,
          child: DropdownButtonFormField<String>(
            initialValue: selectedStatus,
            decoration: const InputDecoration(
              labelText: 'Status',
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
            ),
            items: ['All', 'Open', 'Resolved']
                .map(
                  (value) => DropdownMenuItem(
                    value: value,
                    child: Text(value),
                  ),
                )
                .toList(),
            onChanged: (value) {
              if (value != null) onStatusChanged(value);
            },
          ),
        ),
        OutlinedButton.icon(
          onPressed: onClear,
          icon: const Icon(Icons.refresh),
          label: const Text('Clear filters'),
        ),
      ],
    );
  }
}
