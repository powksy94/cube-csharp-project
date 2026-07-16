import 'package:flutter/material.dart';

import 'settings/key_bindings.dart';
import 'ui/main_menu_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await KeyBindings.instance.load();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'CubeGame',
      debugShowCheckedModeBanner: false,
      home: MainMenuScreen(),
    );
  }
}
