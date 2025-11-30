import 'package:flutter/material.dart';


class ImageScreen extends StatelessWidget {
  const ImageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:SafeArea(
        child: SizedBox(
           height: 400,
        width: 400,
        child: Image.asset('assets/images/1.jpg'),
        
        ),
        
       
        
       )
      
      
    );
  }
}
