// Flutter 3.50.x marks the umbrella Material import as deprecated while
// the framework's Material replacement is still transitioning.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import 'router.dart';

class SecureTalkApp extends StatelessWidget {
  const SecureTalkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'SecureTalk',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      routerConfig: appRouter,
    );
  }
}
