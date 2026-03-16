import 'package:flutter/material.dart';
import 'package:repository_template/common/app_theme/app_theme.dart';
import 'package:repository_template/ui/screens/entrypoint.dart';
import 'package:repository_template/themes/app_theme.dart' hide AppTheme;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gallery App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const App(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class EntryPoint {
  const EntryPoint();
}