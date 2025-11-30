// import 'package:flutter/material.dart';

// class ContainerScreen extends StatelessWidget {
//   const ContainerScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
      
//       // backgroundColor: Colors.amber[50],
//       // body: SafeArea(
//       //   child: Container(
//       //     width: 200,
//       //     height: 200,
//       //     alignment: Alignment.center,
//       //     color: Colors.amberAccent,
//       //     child: const Text('I am a container'),
//       //     decoration:BoxDecoration(
//       //       shape: BoxShape.circle,

//       //       color: Colors.amberAccent,
//       //       border: Border.all(
//       //         color: Colors.black,
//       //         width: 4,
              
//       //       ),


//       //     )
//       //   ),
//       // ),
//     );
//   }
// }


import 'package:flutter/material.dart';

class ContainerScreen extends StatelessWidget {
  const ContainerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,

          alignment: Alignment.centerRight,

          color: const Color.fromARGB(255, 255, 255, 255),
          child: const Text('I am a container'),
  
        ),
      ),
    );
  }
}
