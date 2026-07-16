import 'package:flutter/material.dart';

import 'app_router.dart';
import '../core/theme/app_theme.dart';

class ZyphrowApp extends StatelessWidget {
  const ZyphrowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Zyphrow',
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
    );
  }
}