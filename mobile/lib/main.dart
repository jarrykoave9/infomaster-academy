import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/api.dart';
import 'screens/auth_screen.dart';
import 'screens/shell.dart';
import 'state/app_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final api = Api();
  await api.load();
  final auth = AuthState(api);
  await auth.bootstrap();
  final theme = ThemeState();
  await theme.load();
  runApp(MultiProvider(
    providers: [
      Provider<Api>.value(value: api),
      ChangeNotifierProvider<AuthState>.value(value: auth),
      ChangeNotifierProvider<ThemeState>.value(value: theme),
    ],
    child: const InfoMasterApp(),
  ));
}

class InfoMasterApp extends StatelessWidget {
  const InfoMasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeState>();
    final auth = context.watch<AuthState>();
    ThemeData build(Brightness b) => ThemeData(
          useMaterial3: true,
          colorSchemeSeed: const Color(0xFF1565C0),
          brightness: b,
        );
    return MaterialApp(
      title: 'InfoMaster Academy',
      debugShowCheckedModeBanner: false,
      theme: build(Brightness.light),
      darkTheme: build(Brightness.dark),
      themeMode: theme.mode,
      home: auth.loggedIn ? const Shell() : const AuthScreen(),
    );
  }
}
