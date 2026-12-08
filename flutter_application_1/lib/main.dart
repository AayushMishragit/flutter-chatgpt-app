import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/alert_provider.dart';
import '../screens/dashboardscreen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SecurityAlertsApp());
}

class SecurityAlertsApp extends StatelessWidget {
  const SecurityAlertsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AlertProvider()..loadData(),
      child: MaterialApp(
        title: 'Security Alerts Dashboard',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF2563EB),
            brightness: Brightness.light,
          ),
          scaffoldBackgroundColor: const Color(0xFFF8FAFC),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFFF8FAFC),
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            centerTitle: false,
          ),
          cardTheme: const CardThemeData(color: Colors.white, elevation: 0),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
          ),
        ),
        home: const DashboardScreen(),
      ),
    );
  }
}
