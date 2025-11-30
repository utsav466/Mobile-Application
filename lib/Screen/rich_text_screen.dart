import 'package:flutter/material.dart';

class RichTextScreen extends StatelessWidget {
  const RichTextScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(

      appBar: AppBar(
        title: Text("Area of Circle"),
        backgroundColor: const Color.fromARGB(255, 5, 5, 5),

      ),
      body: RichText(text: const TextSpan(
        text: 'Hello',
        style: TextStyle(
          color: Colors.black,
          fontSize:30,
          ),
          children: <TextSpan>[
            TextSpan(
              text: 'bold',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.amber,
              )
            ),
            TextSpan(
              text: 'world',

            ),
          ]
        ),
        
        )

    );

    
  }
  
  


}