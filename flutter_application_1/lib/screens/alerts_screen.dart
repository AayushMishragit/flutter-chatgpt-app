import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/alert_model.dart';
import '../providers/alert_provider.dart';
import '../widgets/alert_card.dart';
import '../widgets/alert_filters.dart';
import '../widgets/alert_table.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';
import '../widgets/pagination_controls.dart';
import 'alert_screen_detail.dart';

class AlertsScreen extends StatefulWidget {
  final String? initialAppId;

  const AlertsScreen({super.key, this.initialAppId});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  String? _selectedAppId;
  String _selectedSeverity = 'All';
  String _selectedStatus = 'All';
  String _sortBy = 'Newest';
  int _currentPage = 1;

  static const int _pageSize = 5;

  @override
  void initState() {
    super.initState();
    _selectedAppId = widget.initialAppId;
  }

  void _resetPage() {
    setState(() {
      _currentPage = 1;
    });
  }

  void _clearFilters() {
    setState(() {
      _selectedAppId = null;
      _selectedSeverity = 'All';
      _selectedStatus = 'All';
      _sortBy = 'Newest';
      _currentPage = 1;
    });
  }

  List<AlertModel> _getFilteredAlerts(List<AlertModel> alerts) {
    final filtered = alerts.where((alert) {
      final matchesApp =
          _selectedAppId == null || alert.appId == _selectedAppId;

      final matchesSeverity =
          _selectedSeverity == 'All' || alert.severity == _selectedSeverity;

      final matchesStatus =
          _selectedStatus == 'All' ||
          alert.status == _selectedStatus.toLowerCase();

      return matchesApp && matchesSeverity && matchesStatus;
    }).toList();

    if (_sortBy == 'Newest') {
      filtered.sort((a, b) => b.reportedAt.compareTo(a.reportedAt));
    } else {
      const priority = {'High': 0, 'Medium': 1, 'Low': 2, 'Unknown': 3};

      filtered.sort((a, b) {
        final comparison = (priority[a.severity] ?? 3).compareTo(
          priority[b.severity] ?? 3,
        );

        if (comparison != 0) return comparison;

        return b.reportedAt.compareTo(a.reportedAt);
      });
    }

    return filtered;
  }

  void _openAlert(AlertModel alert) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AlertDetailScreen(alertId: alert.id)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AlertProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Scaffold(body: LoadingView());
        }

        if (provider.hasError) {
          return Scaffold(
            appBar: AppBar(title: const Text('Security Alerts')),
            body: ErrorView(
              message: provider.errorMessage ?? 'Unknown error',
              onRetry: provider.loadData,
            ),
          );
        }

        final filteredAlerts = _getFilteredAlerts(provider.alerts);

        final totalPages = (filteredAlerts.length / _pageSize).ceil().clamp(
          1,
          999999,
        );

        if (_currentPage > totalPages) {
          _currentPage = totalPages;
        }

        final startIndex = (_currentPage - 1) * _pageSize;

        final paginatedAlerts = filteredAlerts
            .skip(startIndex)
            .take(_pageSize)
            .toList();

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Security Alerts',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          body: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 900;

              return ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text(
                    '${filteredAlerts.length} alerts found',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 18),

                  AlertFilters(
                    apps: provider.apps,
                    selectedAppId: _selectedAppId,
                    selectedSeverity: _selectedSeverity,
                    selectedStatus: _selectedStatus,
                    onAppChanged: (value) {
                      setState(() {
                        _selectedAppId = value;
                        _currentPage = 1;
                      });
                    },
                    onSeverityChanged: (value) {
                      setState(() {
                        _selectedSeverity = value;
                        _currentPage = 1;
                      });
                    },
                    onStatusChanged: (value) {
                      setState(() {
                        _selectedStatus = value;
                        _currentPage = 1;
                      });
                    },
                    onClear: _clearFilters,
                  ),

                  const SizedBox(height: 16),

                  Row(
                    children: [
                      const Text(
                        'Sort by',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(width: 12),
                      DropdownButton<String>(
                        value: _sortBy,
                        items: const [
                          DropdownMenuItem(
                            value: 'Newest',
                            child: Text('Newest first'),
                          ),
                          DropdownMenuItem(
                            value: 'Severity',
                            child: Text('Severity priority'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              _sortBy = value;
                              _currentPage = 1;
                            });
                          }
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  if (filteredAlerts.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(40),
                      child: Column(
                        children: [
                          Icon(Icons.search_off, size: 48, color: Colors.grey),
                          SizedBox(height: 12),
                          Text(
                            'No alerts found',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text('Try changing your filters.'),
                        ],
                      ),
                    )
                  else if (isWide)
                    AlertTable(
                      alerts: paginatedAlerts,
                      getApp: provider.getAppById,
                      onTap: _openAlert,
                    )
                  else
                    ...paginatedAlerts.map(
                      (alert) => AlertCard(
                        alert: alert,
                        app: provider.getAppById(alert.appId),
                        onTap: () => _openAlert(alert),
                      ),
                    ),

                  if (filteredAlerts.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Text(
                      'Showing ${startIndex + 1}–'
                      '${startIndex + paginatedAlerts.length} '
                      'of ${filteredAlerts.length}',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                    const SizedBox(height: 8),
                    PaginationControls(
                      currentPage: _currentPage,
                      totalPages: totalPages,
                      onPageChanged: (page) {
                        setState(() {
                          _currentPage = page;
                        });
                      },
                    ),
                  ],
                ],
              );
            },
          ),
        );
      },
    );
  }
}
