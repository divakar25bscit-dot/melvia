import 'package:flutter/material.dart';
import 'router.dart';
import 'theme/app_theme.dart';
import 'utils/constants.dart';

class MelviaApp extends StatelessWidget {
  const MelviaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: appRouter,
    );
  }
}

