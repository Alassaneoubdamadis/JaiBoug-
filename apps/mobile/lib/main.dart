import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'screens/splash_screen.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const JaiBougeApp());
}

class JaiBougeApp extends StatelessWidget {
  const JaiBougeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JaiBougé',
      debugShowCheckedModeBanner: false,
      theme: JaiTheme.light(),
      home: const SplashScreen(),
    );
  }
}
