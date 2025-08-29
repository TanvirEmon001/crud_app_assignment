import 'package:assignment3_crud/screens/home_screen.dart';
import 'package:flutter/material.dart';

class CrudApp extends StatelessWidget {
  const CrudApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.cyanAccent,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.greenAccent
        )
      ),
    );
  }

}