import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() => runApp(const MovieZoneApp());

class MovieZoneApp extends StatelessWidget {
  const MovieZoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    const red = Color(0xFFE50914);
    return MaterialApp(
      title: 'MovieZone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF090909),
        colorScheme: const ColorScheme.dark(
          primary: red,
          secondary: red,
          surface: Color(0xFF171717),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF090909),
          elevation: 0,
          centerTitle: false,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
