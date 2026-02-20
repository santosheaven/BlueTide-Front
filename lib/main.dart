import 'package:bluetide/core/di/injection.dart';
import 'package:bluetide/core/router/app_router.dart';
import 'package:bluetide/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialise dependency injection (GetIt).
  await configureDependencies();

  runApp(const BlueTideApp());
}

class BlueTideApp extends StatefulWidget {
  const BlueTideApp({super.key});

  @override
  State<BlueTideApp> createState() => _BlueTideAppState();
}

class _BlueTideAppState extends State<BlueTideApp> {
  /// Shared auth notifier — will be driven by AuthBloc in Phase 1.
  final _isAuthenticated = ValueNotifier<bool>(false);

  late final _router = createRouter(_isAuthenticated);

  @override
  void dispose() {
    _isAuthenticated.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'BlueTide Property Manager',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      routerConfig: _router,
    );
  }
}
