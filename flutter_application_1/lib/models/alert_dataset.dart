//this coverts json to alert lists 

import 'app_model.dart';
import 'alert_model.dart';

class AlertDataset {
  final List<AppModel> apps;
  final List<AlertModel> alerts;

  const AlertDataset({
    required this.apps,
    required this.alerts,
  });

  factory AlertDataset.fromJson(Map<String, dynamic> json) {
    return AlertDataset(
      apps: (json['apps'] as List)
          .map(
            (item) => AppModel.fromJson(
              Map<String, dynamic>.from(item as Map),
            ),
          )
          .toList(),
      alerts: (json['alerts'] as List)
          .map(
            (item) => AlertModel.fromJson(
              Map<String, dynamic>.from(item as Map),
            ),
          )
          .toList(),
    );
  }
}
