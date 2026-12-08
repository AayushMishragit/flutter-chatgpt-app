
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../providers/alert_provider.dart';
import '../widgets/error_view.dart';
import '../widgets/severity_chip.dart';

class AlertDetailScreen extends StatelessWidget {
  final String alertId;

  const AlertDetailScreen({
    super.key,
    required this.alertId,
  });

  Future<void> _confirmResolve(
    BuildContext context,
    AlertProvider provider,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Resolve alert?'),
          content: const Text(
            'Are you sure you want to mark this security alert as resolved?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Resolve'),
            ),
          ],
        );
      },
    );

    if (confirmed == true && context.mounted) {
      final success = provider.resolveAlert(alertId);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            success
                ? 'Alert resolved successfully.'
                : 'Unable to resolve this alert.',
          ),
        ),
      );
    }
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 125,
            child: Text(
              label,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AlertProvider>(
      builder: (context, provider, child) {
        final alert = provider.getAlertById(alertId);

        if (provider.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (provider.hasError) {
          return Scaffold(
            appBar: AppBar(title: const Text('Alert Details')),
            body: ErrorView(
              message: provider.errorMessage ?? 'Unknown error',
              onRetry: provider.loadData,
            ),
          );
        }

        if (alert == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Alert Details')),
            body: const Center(child: Text('Alert not found.')),
          );
        }

        final app = provider.getAppById(alert.appId);

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Alert Details',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Security Alert',
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SeverityChip(severity: alert.severity),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      alert.id,
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                    const Divider(height: 30),

                    _detailRow('Application', app?.name ?? 'Unknown'),
                    _detailRow(
                      'Platform',
                      app?.platform.toUpperCase() ?? '-',
                    ),
                    _detailRow('Application ID', alert.appId),
                    _detailRow('Threat Type', alert.threatLabel),
                    _detailRow('Threat Code', alert.threatType),
                    _detailRow('Severity', alert.severity),
                    _detailRow('Device Model', alert.deviceModel),
                    _detailRow('OS Version', alert.osVersion),
                    _detailRow(
                      'Reported At',
                      DateFormat('dd MMM yyyy, hh:mm:ss a')
                          .format(alert.reportedAt),
                    ),
                    _detailRow(
                      'Status',
                      alert.status.toUpperCase(),
                    ),

                    const Divider(height: 30),

                    if (alert.isOpen)
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            _confirmResolve(context, provider);
                          },
                          icon: const Icon(Icons.check_circle_outline),
                          label: const Text('Resolve Alert'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green.shade700,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              vertical: 15,
                            ),
                          ),
                        ),
                      )
                    else
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: Colors.green,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'This alert has been resolved',
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
