
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:portfolio/app_theme/app_theme.dart';
import 'package:portfolio/router/router.dart';

void main() {

  runApp(
    const ProviderScope(
      child: MyApp(),
    )
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appRuter = ref.watch(goRouterProvider);

    return MaterialApp.router(
        routerConfig: appRuter,
        theme: AppTheme().getTheme(),
        debugShowCheckedModeBanner: false,);
  }
}

