import 'package:chati/pages/auth/auth_page.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';

class ChatiApp extends StatelessWidget {
  const ChatiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      builder: DevicePreview.appBuilder,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF292F3F),
      ),
      home: const AuthPage(),
    );
  }
}
