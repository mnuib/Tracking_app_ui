import 'package:flutter/material.dart';
import 'constant.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/home_screen.dart';
import 'screens/map_screen.dart';

void main() {
  runApp(TrackApp());
}

class TrackApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tracker',
      theme: appTheme,
      initialRoute: '/',
      routes: {
        '/': (ctx) => SplashScreen(),
        '/login': (ctx) => LoginScreen(),
        '/signup': (ctx) => SignupScreen(),
        '/home': (ctx) => HomeScreen(),
        '/map': (ctx) => MapScreen(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
