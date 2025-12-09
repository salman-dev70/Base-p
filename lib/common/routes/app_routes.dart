import 'package:base_project_with_bloc/common/routes/routes_name.dart';
import 'package:base_project_with_bloc/features/home/view/home_screen.dart';
import 'package:flutter/material.dart';

class AppPages {
  static Map<String, WidgetBuilder> routes = {
    AppRoutes.home: (_) => const HomeScreen(),
  };
}
