import 'package:flutter/material.dart';
import 'package:frontend/app/route_names.dart';
import 'package:frontend/app/routes.dart';

import '../core/theme/app_theme.dart';

class ZyphrowApp extends StatelessWidget {
  const ZyphrowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zyphrow',
      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,

      initialRoute: RouteNames.splash,
      routes: AppRoutes.routes,
    );
  }
}