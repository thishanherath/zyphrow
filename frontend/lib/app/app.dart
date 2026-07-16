import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

class ZyphrowApp extends StatelessWidget {
  const ZyphrowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zyphrow',
      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,

      home: const Scaffold(
        body: Center(
          child: Text("Welcome to Zyphrow"),
        ),
      ),
    );
  }
}