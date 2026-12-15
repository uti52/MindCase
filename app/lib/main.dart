import 'package:flutter/material.dart';

import 'package:app/core/router/app_router.dart';
import 'package:app/core/theme/app_theme.dart';
import 'package:app/services/auth_service.dart';
import 'package:app/state/game_state.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // APP CONFIGURATION
      debugShowCheckedModeBanner: false,
      title: 'MindCase',

      // THEME CONFIGURATION
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.light,

      // ROUTING CONFIGURATION
      initialRoute: AppRouter.login2,
      routes: AppRouter.routes,
    );
  }
}
