//repreents an app modal that shows the id,name,platform
class AppModel {
  final String id;
  final String name;
  final String platform;

  const AppModel({
    required this.id,
    required this.name,
    required this.platform,
  });

  factory AppModel.fromJson(Map<String, dynamic> json) {
    return AppModel(
      id: json['id'] as String,
      name: json['name'] as String,
      platform: (json['platform'] as String).toLowerCase(),
    );
  }
}
