//shows an application with platform name and data a single application data card
import 'package:flutter/material.dart';

import '../models/app_model.dart';
import '../screens/alerts_screen.dart';

class AppAlertCard extends StatelessWidget {
  final AppModel app;
  final int openAlertCount;

  const AppAlertCard({
    super.key,
    required this.app,
    required this.openAlertCount,
  });

  @override
  Widget build(BuildContext context) {
    final isAndroid = app.platform == 'android';

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        leading: CircleAvatar(
          backgroundColor: Colors.blue.shade50,
          child: Icon(
            isAndroid ? Icons.android : Icons.phone_iphone,
            color: Colors.blue.shade700,
          ),
        ),
        title: Text(
          app.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          app.platform.toUpperCase(),
          style: const TextStyle(fontSize: 11),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '$openAlertCount open',
                style: TextStyle(
                  color: Colors.blue.shade800,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AlertsScreen(
                initialAppId: app.id,
              ),
            ),
          );
        },
      ),
    );
  }
}
