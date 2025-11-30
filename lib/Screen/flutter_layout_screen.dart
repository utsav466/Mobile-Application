import 'package:flutter/material.dart';

class FlutterLayoutScreen extends StatelessWidget {
  const FlutterLayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Simple Layout")),
      body: Container(
        padding: EdgeInsets.all(20),
        width: double.infinity,
        
        
        child: Row(
        
          
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          
          children: [

            // Column 1
            Spacer(),
            Column(
              mainAxisSize: MainAxisSize.min,

              children: [Icon(Icons.home, size: 40), Text("Home")],
            ),

            Spacer(),

            // Column 2
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [Icon(Icons.route, size: 40), Text("Star")],
            ),
            Spacer(),

            // Column 3
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [Icon(Icons.share, size: 40), Text("Profile")],
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }
}