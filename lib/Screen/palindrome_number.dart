import 'package:flutter/material.dart';

class PalindromeNumberScreen extends StatefulWidget {
  const PalindromeNumberScreen({super.key});

  @override
  State<PalindromeNumberScreen> createState() => _PalindromeNumberScreenState();
}

class _PalindromeNumberScreenState extends State<PalindromeNumberScreen> {
  TextEditingController numController = TextEditingController();
  String result = "";

  void checkPalindrome() {
    int number = int.tryParse(numController.text) ?? 0;

    int temp = number;
    int reverse = 0;

    // Reverse the number
    while (temp > 0) {
      int digit = temp % 10;
      reverse = (reverse * 10) + digit;
      temp ~/= 10; // remove last digit
    }

    // Compare
    if (reverse == number) {
      setState(() {
        result = "$number is a Palindrome Number";
      });
    } else {
      setState(() {
        result = "$number is NOT a Palindrome Number";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Palindrome Number Checker"),
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          children: [
            TextField(
              controller: numController,
              decoration: InputDecoration(
                labelText: "Enter a Number",
                hintText: "e.g 121",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 8),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: checkPalindrome,
                child: Text("Check Palindrome"),
              ),
            ),

            SizedBox(height: 8),
            Text("Result : $result", style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}