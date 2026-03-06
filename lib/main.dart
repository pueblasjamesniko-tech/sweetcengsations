import 'package:flutter/material.dart';
import 'login.dart';
import 'registration.dart';
import 'dashboard.dart';
import 'profile.dart';
import 'settings.dart';
import 'home.dart';

void main() {
  runApp(MyApp());
}

// 🎨 Luxury Color Palette
const Color cream = Color(0xFFFFF8E1);
const Color mocha = Color(0xFF6D4C41);
const Color lightMocha = Color(0xFFA1887F);

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sweet Cengsations',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        scaffoldBackgroundColor: cream,

        appBarTheme: AppBarTheme(
          backgroundColor: cream,
          elevation: 0,
          iconTheme: IconThemeData(color: mocha),
          titleTextStyle: TextStyle(
            color: mocha,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),

        drawerTheme: DrawerThemeData(backgroundColor: cream),

        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: cream,
          selectedItemColor: mocha,
          unselectedItemColor: lightMocha,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: mocha,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
        ),

        colorScheme: ColorScheme.light(primary: mocha, background: cream),
      ),

      initialRoute: '/',
      routes: {
        '/': (context) => Login(),
        '/register': (context) => Registration(),
        '/dashboard': (context) => Dashboard(),
        '/profile': (context) => Profile(),
        '/settings': (context) => Settings(),
        '/home': (context) => Home(),
      },
    );
  }
}
