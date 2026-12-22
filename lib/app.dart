import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'core/routes/app_router.dart';

class NexoraApp extends StatelessWidget {
  const NexoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'NEXORA Technology',

      debugShowCheckedModeBanner: false,

      theme: AppTheme.darkTheme,

      routerConfig: appRouter,
    );
  }
}
