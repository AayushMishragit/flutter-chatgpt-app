//Reads the local JSON asset, simulates loading time, and returns parsed application data.

import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/alert_dataset.dart';

class AlertRepository {
  static const bool simulateError = false;

  Future<AlertDataset> loadAlerts() async {
    await Future.delayed(const Duration(seconds: 1));

    if (simulateError) {
      throw Exception('Failed to load security alerts.');
    }

    final jsonString = await rootBundle.loadString(
      'assets/alerts.json',
    );

    final Map<String, dynamic> jsonData =
        jsonDecode(jsonString) as Map<String, dynamic>;

    return AlertDataset.fromJson(jsonData);
  }
}
