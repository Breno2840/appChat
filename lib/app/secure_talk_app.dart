// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:dynamic_color/dynamic_color.dart';

import '../core/theme/app_theme.dart';
import 'router.dart';

class SecureTalkApp extends StatelessWidget {
  const SecureTalkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppThemeController.mode,
      builder: (context, mode, _) => ValueListenableBuilder<bool>(
        valueListenable: AppThemeController.dynamicColors,
        builder: (context, useDynamic, _) => DynamicColorBuilder(
          builder: (lightDynamic, darkDynamic) {
            return MaterialApp.router(
              title: 'SecureTalk',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light(dynamicScheme: useDynamic ? lightDynamic : null),
              darkTheme: AppTheme.dark(dynamicScheme: useDynamic ? darkDynamic : null),
              themeMode: mode,
              routerConfig: appRouter,
            );
          },
        ),
      ),
    );
  }
}
