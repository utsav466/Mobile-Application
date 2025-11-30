// import 'package:flutter/material.dart';

// void main() {
//   // JIT: Just-In-Time
//   // AOT: Ahead-Of-Time
//   runApp(const App());
// }

// // Stateless widget
// class App extends StatelessWidget {
//   const App({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(
//           title: const Text("assdsd asd"),
//           backgroundColor: Colors.greenAccent,
//         ),
//         body: const Center(child: Text("Hello asdsds")),
//       ),
//     );
//   }
// }


// stless
// import 'package:utsav_thapa_230316_flutter/Screen/dashboard_screen.dart';
// import 'package:utsav_thapa_230316_flutter/Screen/arithmetic_screen.dart';
// import 'package:flutter/material.dart';

// class App extends StatelessWidget {
//   const App({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: DashboardScreen(),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:utsav_thapa_230316_flutter/app.dart';

void main() {
  runApp(App());
  // JIT: Just in time : HOT RELOAD
  // AOT : Ahead of time : Run time -> prod
}