import 'package:app/core/router/app_router.dart';
import 'package:app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MindCase',
      theme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      initialRoute: AppRouter.login2,
      routes: AppRouter.routes,
    );
  }
}
