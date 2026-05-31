//app.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'shared/theme/util.dart';
import 'shared/theme/theme.dart';
import 'core/providers/app_providers.dart';
import 'features/auth/presentation/screens/login_screen.dart';
import 'features/auth/presentation/screens/register_screen.dart';
import 'features/books/presentation/screens/home_screen.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  static _MyAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>();

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  ThemeMode get themeMode => _themeMode;

  @override
  Widget build(BuildContext context) {
    final textTheme = createTextTheme(context, 'Inter', 'Poppins');
    final materialTheme = MaterialTheme(textTheme);

    return MultiProvider(
      providers: AppProviders.providers,
      child: MaterialApp(
        title: 'Comics App',
        debugShowCheckedModeBanner: false,
        themeMode: _themeMode,
        theme: materialTheme.light(),
        darkTheme: materialTheme.dark(),
        initialRoute: '/login',
        routes: {
          '/login': (_) => const LoginScreen(),
          '/register': (_) => const RegisterScreen(),
          '/home': (_) => const HomeScreen(),
        },
      ),
    );
  }
}