import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'core/routing/app_router.dart';
import 'feature/todos/presentation/state/todo_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  // 1. Tell Flutter to ensure its engine is fully running before doing background work
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Open the phone's memory (SharedPreferences)
  final prefs = await SharedPreferences.getInstance();

  runApp(
    // 3. Inject the opened memory into Riverpod
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context,WidgetRef ref) {

    final goRouter = ref.read(goRouterProvider);
    return MaterialApp.router(
      title: 'To-Do App',
      theme: AppTheme.lightTheme,
      routerConfig: goRouter,
    );
  }
}

