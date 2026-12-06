import 'package:flutter/material.dart';
import '../model/project_model.dart';
import '../screens/home_screen.dart';
import '../screens/profile_detail_screen.dart';
import '../screens/project_detail_screen.dart';

class AppRoutes {
  // Daftar Routename
  static const String home = '/';
  static const String about = '/about';
  static const String projectDetail = '/project-detail';

  // 1. Static Routes (Routename)
  static Map<String, WidgetBuilder> getRoutes({
    required VoidCallback onToggleTheme,
    required bool isDarkMode,
  }) {
    return {
      home: (context) => HomeScreen(
            onToggleTheme: onToggleTheme,
            isDarkMode: isDarkMode,
          ),
      about: (context) => const ProfileDetailScreen(),
    };
  }

  // 2. Dynamic Routes (Routing Dynamic dengan arguments)
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    if (settings.name == projectDetail) {
      final project = settings.arguments as ProjectModel;
      return MaterialPageRoute(
        builder: (context) => ProjectDetailScreen(project: project),
      );
    }
    return null;
  }
}
