//widget
//stless

import 'package:flutter/material.dart';
import 'package:utsav_thapa_230316_flutter/Screen/dashboard_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false, // Remove debug banner
      theme: ThemeData(
        primarySwatch: Colors.green, // App primary color
      ),
      home: const DashboardScreen(), // Main screen
    
    );
  }
}

