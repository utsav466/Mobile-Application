import 'package:flutter/material.dart';
import 'package:utsav_thapa_230316_flutter/Screen/arithmetic_screen.dart';
import 'package:utsav_thapa_230316_flutter/Screen/area_of_circle.dart';
import 'package:utsav_thapa_230316_flutter/Screen/column_screen.dart';
import 'package:utsav_thapa_230316_flutter/Screen/container_screen.dart';
import 'package:utsav_thapa_230316_flutter/Screen/flexible_expanded_screen.dart';
import 'package:utsav_thapa_230316_flutter/Screen/flutter_layout_screen.dart';
import 'package:utsav_thapa_230316_flutter/Screen/image_screen.dart';
import 'package:utsav_thapa_230316_flutter/Screen/simple_interest_screen.dart';
import 'package:utsav_thapa_230316_flutter/Screen/palindrome_number.dart';
import 'package:utsav_thapa_230316_flutter/Screen/rich_text_screen.dart';
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard".toUpperCase()),
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 25,
          fontFamily: "Montserrat",
          fontWeight: FontWeight.bold,
        
          
        ),
        backgroundColor: Colors.deepOrange,
      ),

      

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 🔵 Arithmetic Button
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ArithmeticScreen(),
                  ),
                );
              },
              child: const Text("Arithmetic Operations"),
            ),

            const SizedBox(height: 12),

            // 🔵 Area of Circle Button
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AreaOfCircleScreen(),
                  ),
                );
              },
              child: const Text("Area of Circle Calculator"),
            ),

            const SizedBox(height: 12),

            // 🔵 Simple Interest Button
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SimpleInterestScreen(),
                  ),
                );
              },
              child: const Text("Simple Interest Calculator"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PalindromeNumberScreen(),
                  ),
                );
              },
              child: const Text("Palindrome Number"),
            ),

             
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const RichTextScreen(),
                  ),
                );
              },
              child: const Text("RichText"),
            ),
                        
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FlutterLayoutScreen(),
                  ),
                );
              },
              child: const Text("Flutter Layout"),
            ),
            
                   ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ColumnScreen(),
                  ),
                );
              },
              child: const Text("Column Screen"),
            ),
                       ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ContainerScreen(),
                  ),
                );
              },
              child: const Text("Container Screen"),
            ),
             ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ImageScreen(),
                  ),
                );
              },
              child: const Text("Container Screen"),
            ),
                 ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FlexibleExpandedScreen(),
                  ),
                );
              },
              child: const Text("FlexibleExpandedScreen"),
            ),
            
          ],
        ),
      ),
    );
  }
}