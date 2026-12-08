//lert for resolving status or soverginity and sttus
class AlertModel {
  final String id;
  final String appId;
  final String threatType;
  final String severity;
  final String deviceModel;
  final String osVersion;
  final DateTime reportedAt;
  final String status;

  const AlertModel({
    required this.id,
    required this.appId,
    required this.threatType,
    required this.severity,
    required this.deviceModel,
    required this.osVersion,
    required this.reportedAt,
    required this.status,
  });

  factory AlertModel.fromJson(Map<String, dynamic> json) {
    return AlertModel(
      id: json['id'] as String,
      appId: json['appId'] as String,
      threatType: json['threatType'] as String,
      severity: _normalizeSeverity(json['severity']),
      deviceModel: json['deviceModel']?.toString() ?? 'Unknown',
      osVersion: json['osVersion']?.toString() ?? '-',
      reportedAt: DateTime.fromMillisecondsSinceEpoch(
        (json['reportedAt'] as num).toInt(),
      ),
      status: (json['status'] as String).toLowerCase(),
    );
  }

  static String _normalizeSeverity(dynamic value) {
    switch (value.toString().toLowerCase()) {
      case 'high':
        return 'High';
      case 'medium':
        return 'Medium';
      case 'low':
        return 'Low';
      default:
        return 'Unknown';
    }
  }

  String get threatLabel {
    switch (threatType) {
      case 'ROOT_DETECTED':
        return 'Rooted device';
      case 'JAILBREAK_DETECTED':
        return 'Jailbroken iPhone';
      case 'HOOKING_FRAMEWORK':
        return 'Hooking tool detected';
      case 'SCREEN_OVERLAY':
        return 'Screen overlay detected';
      case 'APP_TAMPERED':
        return 'App was modified';
      case 'EMULATOR':
        return 'Running on emulator';
      case 'DEBUGGER_ATTACHED':
        return 'Debugger attached';
      case 'SCREEN_RECORDING':
        return 'Screen recording detected';
      default:
        return threatType;
    }
  }

  bool get isOpen => status == 'open';

  bool get isResolved => status == 'resolved';

  AlertModel copyWith({String? status}) {
    return AlertModel(
      id: id,
      appId: appId,
      threatType: threatType,
      severity: severity,
      deviceModel: deviceModel,
      osVersion: osVersion,
      reportedAt: reportedAt,
      status: status ?? this.status,
    );
  }
}
