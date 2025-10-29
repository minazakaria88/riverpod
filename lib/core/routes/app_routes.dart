import 'package:flutter/material.dart';
import 'package:osolutions_riverpod/core/routes/routes.dart';
import 'package:osolutions_riverpod/home/presentation/screens/tasks_screen.dart';
import '../../login/presentation/login_screen.dart';

class AppRoutes {
  static Route? onGenerateRoute(RouteSettings setting) {
    switch (setting.name) {
      case Routes.login:
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case Routes.allTask:
        return MaterialPageRoute(builder: (_) => TasksScreen());
      default:
        return null;
    }
  }
}
