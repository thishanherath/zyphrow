import 'package:flutter/material.dart';

class ZyphrowApp extends StatelessWidget {
  const ZyphrowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zyphrow',
      debugShowCheckedModeBanner: false,
      home: const Scaffold(
        body: Center(
          child: Text('Welcome to Zyphrow!'),
        ),
      ),
    );
  }
}