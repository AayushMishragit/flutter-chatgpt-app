//able of alerts
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/alert_model.dart';
import '../models/app_model.dart';
import 'severity_chip.dart';

class AlertTable extends StatelessWidget {
  final List<AlertModel> alerts;
  final AppModel? Function(String appId) getApp;
  final ValueChanged<AlertModel> onTap;

  const AlertTable({
    super.key,
    required this.alerts,
    required this.getApp,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columnSpacing: 26,
        columns: const [
          DataColumn(label: Text('Alert ID')),
          DataColumn(label: Text('Application')),
          DataColumn(label: Text('Threat')),
          DataColumn(label: Text('Severity')),
          DataColumn(label: Text('Device')),
          DataColumn(label: Text('Reported At')),
          DataColumn(label: Text('Status')),
        ],
        rows: alerts.map((alert) {
          final app = getApp(alert.appId);

          return DataRow(
            onSelectChanged: (_) => onTap(alert),
            cells: [
              DataCell(Text(alert.id)),
              DataCell(
                Text(
                  '${app?.name ?? 'Unknown'} (${app?.platform ?? '-'})',
                ),
              ),
              DataCell(Text(alert.threatLabel)),
              DataCell(SeverityChip(severity: alert.severity)),
              DataCell(Text(alert.deviceModel)),
              DataCell(
                Text(
                  DateFormat('dd MMM yyyy, hh:mm a')
                      .format(alert.reportedAt),
                ),
              ),
              DataCell(
                Text(
                  alert.status.toUpperCase(),
                  style: TextStyle(
                    color: alert.isOpen
                        ? Colors.orange.shade800
                        : Colors.green.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
