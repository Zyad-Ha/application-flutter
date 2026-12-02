import 'package:flutter/material.dart';
import 'package:library_app/pages/libraryPage.dart';
import 'package:library_app/pages/loginPage.dart';
import 'package:library_app/pages/registrationPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => RegistrationPage(),
        '/login': (context) => LoginPage(),
        '/library': (context) => LibraryPage(),
      },
    );
  }
}
