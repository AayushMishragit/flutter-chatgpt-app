//the state manager for the error handling and data display process
import 'package:flutter/foundation.dart';

import '../data/alert_repository.dart';
import '../models/alert_model.dart';
import '../models/app_model.dart';

class AlertProvider extends ChangeNotifier {
  final AlertRepository _repository = AlertRepository();

  List<AppModel> _apps = [];
  List<AlertModel> _alerts = [];

  bool _isLoading = false;
  String? _errorMessage;

  List<AppModel> get apps => List.unmodifiable(_apps);

  List<AlertModel> get alerts => List.unmodifiable(_alerts);

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  bool get hasError => _errorMessage != null;

  int get totalAlerts => _alerts.length;

  int get totalOpenAlerts =>
      _alerts.where((alert) => alert.isOpen).length;

  int get totalResolvedAlerts =>
      _alerts.where((alert) => alert.isResolved).length;

  int get highSeverityOpenAlerts => _alerts
      .where(
        (alert) =>
            alert.isOpen && alert.severity == 'High',
      )
      .length;

  Future<void> loadData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final dataset = await _repository.loadAlerts();

      _apps = dataset.apps;
      _alerts = dataset.alerts;
    } catch (error) {
      _errorMessage = error
          .toString()
          .replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  AppModel? getAppById(String appId) {
    for (final app in _apps) {
      if (app.id == appId) return app;
    }
    return null;
  }

  AlertModel? getAlertById(String alertId) {
    for (final alert in _alerts) {
      if (alert.id == alertId) return alert;
    }
    return null;
  }

  int getOpenAlertCountForApp(String appId) {
    return _alerts
        .where(
          (alert) =>
              alert.appId == appId && alert.isOpen,
        )
        .length;
  }

  bool resolveAlert(String alertId) {
    final index = _alerts.indexWhere(
      (alert) => alert.id == alertId,
    );

    if (index == -1 || !_alerts[index].isOpen) {
      return false;
    }

    _alerts[index] = _alerts[index].copyWith(
      status: 'resolved',
    );

    notifyListeners();
    return true;
  }
}
