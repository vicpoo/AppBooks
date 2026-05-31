//app.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'shared/theme/util.dart';
import 'shared/theme/theme.dart';
import 'package:device_preview/device_preview.dart';
import 'features/profile/presentation/profile_page.dart';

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
      _themeMode =
      _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  ThemeMode get themeMode => _themeMode;

  @override
  Widget build(BuildContext context) {
    final textTheme = createTextTheme(context, 'Inter', 'Poppins');
    final materialTheme = MaterialTheme(textTheme);

    return MaterialApp(
      title: 'Comics App',
      debugShowCheckedModeBanner: false,

      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,

      themeMode: _themeMode,
      theme: materialTheme.light(),
      darkTheme: materialTheme.dark(),

      home: const ProfilePage(),
    );
  }
}