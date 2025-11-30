import 'package:flutter/material.dart';
import '../common/my_snack_bar.dart';


// class FlexibleExpandedScreen extends StatelessWidget {
//   const FlexibleExpandedScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color.fromARGB(255, 255, 255, 255),
//       body: SafeArea(
//         child: Column(
//           children: [
//             Expanded(
//               flex: 1,
//               child: GestureDetector(
//                 onTap: () {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(
//                       backgroundColor: Colors.red,

//                       content: Text("I am container 1"),
//                       duration: Duration(seconds: 3),
//                       behavior: SnackBarBehavior.floating,
                      
//                     ),
//                   );
//                 },
//                 child: Container(
//                   width: double.infinity,
//                   height: 300,
//                   color: Colors.green,
//                   alignment: Alignment.center,
//                   child: const Text(
//                     "1",
//                     style: TextStyle(
//                       fontSize: 100,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             Expanded(
//               flex: 2,
//               child: GestureDetector(
//                 onTap: () {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(
//                       backgroundColor: Colors.green,
//                       content: Text("I am container 2"),
//                       duration: Duration(seconds: 1),
//                       behavior: SnackBarBehavior.floating,

//                     ),
//                   );
//                 },
//                 child: Container(
//                   width: double.infinity,
//                   height: 300,
//                   color: Colors.yellow,
//                   alignment: Alignment.center,
//                   child: const Text(
//                     "2",
//                     style: TextStyle(
//                       fontSize: 100,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class FlexibleExpandedScreen extends StatelessWidget {
  const FlexibleExpandedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 1,
              child: GestureDetector(
                onTap: () {
                  showMySnackBar(
                    context: context,
                    message: "I am container 1",
                    color: Colors.red,
                  );
                },
                child: Container(
                  width: double.infinity,
                  height: 300,
                  color: Colors.green,
                  alignment: Alignment.center,
                  child: const Text(
                    "1",
                    style: TextStyle(fontSize: 100),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: GestureDetector(
                onTap: () {
                  showMySnackBar(
                    context: context,
                    message: "I am container 2",
                    color: Colors.green,
                  );
                },
                child: Container(
                  width: double.infinity,
                  height: 300,
                  color: Colors.yellow,
                  alignment: Alignment.center,
                  child: const Text(
                    "2",
                    style: TextStyle(fontSize: 100),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}