import 'package:flutter/material.dart';
import 'package:task01/presentation/router/app_router.dart';

import 'core/di/injection.dart';

void main() {
  configureDependencies();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Scanner Tabs Demo',
      routerConfig: _appRouter.config(),
    );
  }
}
