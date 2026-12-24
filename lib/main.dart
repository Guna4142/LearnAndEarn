import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'screens/home_screen.dart';
import 'theme.dart';
import 'voice.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await Voice.setUp();
  runApp(const LearnAndPlayApp());
}

class LearnAndPlayApp extends StatelessWidget {
  const LearnAndPlayApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Learn and Play',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: blue, useMaterial3: true),
    home: const HomeScreen(),
  );
}
