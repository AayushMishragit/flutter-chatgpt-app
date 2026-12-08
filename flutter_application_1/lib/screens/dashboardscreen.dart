//actual dashboard screen

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/alert_provider.dart';
import '../widgets/app_alert_card.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';
import '../widgets/summary_card.dart';
import 'alerts_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AlertProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Scaffold(
            body: LoadingView(),
          );
        }

        if (provider.hasError) {
          return Scaffold(
            body: ErrorView(
              message: provider.errorMessage ?? 'Unknown error',
              onRetry: provider.loadData,
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Security Dashboard',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            actions: [
              IconButton(
                tooltip: 'Refresh',
                onPressed: provider.loadData,
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
          body: RefreshIndicator(
            onRefresh: provider.loadData,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 850
                    ? 3
                    : constraints.maxWidth >= 550
                        ? 2
                        : 1;

                return ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    const Text(
                      'Overview',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Monitor security events across your applications.',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 22),

                    GridView.count(
                      crossAxisCount: columns,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: columns == 1 ? 2.2 : 1.45,
                      children: [
                        SummaryCard(
                          title: 'Total Alerts',
                          value: provider.totalAlerts,
                          icon: Icons.notifications_active_outlined,
                          color: Colors.blue,
                        ),
                        SummaryCard(
                          title: 'Open Alerts',
                          value: provider.totalOpenAlerts,
                          icon: Icons.warning_amber_rounded,
                          color: Colors.orange,
                        ),
                        SummaryCard(
                          title: 'High Severity Open',
                          value: provider.highSeverityOpenAlerts,
                          icon: Icons.priority_high,
                          color: Colors.red,
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Applications',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const AlertsScreen(),
                              ),
                            );
                          },
                          child: const Text('View all alerts'),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    if (provider.apps.isEmpty)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(24),
                          child: Text('No applications found.'),
                        ),
                      )
                    else
                      ...provider.apps.map(
                        (app) => AppAlertCard(
                          app: app,
                          openAlertCount:
                              provider.getOpenAlertCountForApp(app.id),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}
