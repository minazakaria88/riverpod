import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:osolutions_riverpod/home/presentation/notifier/dark_light_mode.dart';

import 'core/helpers/app_theme.dart';
import 'core/routes/app_routes.dart';
import 'core/routes/routes.dart';

void main() {
  runApp(ProviderScope(
      retry: (error, stackTrace) => null,
      child: const TaskApp()));
}

class TaskApp extends StatelessWidget {
  const TaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final isDark=ref.watch(lightOrDarkProvider);
        return MaterialApp(
          theme: isDark ? darkTheme() : lightTheme(),
          themeMode: isDark ? ThemeMode.dark:ThemeMode.light,
          debugShowCheckedModeBanner: false,
          onGenerateRoute: AppRoutes.onGenerateRoute,
          initialRoute: Routes.allTask,
        );
      },
    );
  }
}

