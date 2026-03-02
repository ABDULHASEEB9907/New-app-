import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:news_app/Screens/splash_screen.dart';

// Conditional import for web platform
import 'webview_stub.dart'
    if (dart.library.html) 'webview_web.dart' as webview_platform;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  if (kIsWeb) {
    webview_platform.initializeWebView();
  }
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'News App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}