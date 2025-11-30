import 'package:flutter/material.dart';

// Single CHild : child
// Multi Child : children
// 1. Column : vertical
// 2. Row :

// two widgets
// 1. stateless
// 2. stateful
// state :

class ArithmeticScreen extends StatefulWidget {
  const ArithmeticScreen({super.key});

  @override
  State<ArithmeticScreen> createState() => _ArithmeticScreenState();
}

class _ArithmeticScreenState extends State<ArithmeticScreen> {
  // int first = 0;
  // int second = 0;

  // COntroller
  final TextEditingController firstController = TextEditingController(
    text: "1",
  );
  final TextEditingController secondController = TextEditingController(
   text: "2",
  );


  int result = 0;

  // Global key for form state
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Arithemtic Operations"),
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // CSS / Style
              TextFormField(
                keyboardType: TextInputType.number,
                controller: firstController,
                decoration: InputDecoration(
                  labelText: "Enter first no",
                  hintText: "e.g 2",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter first no";
                  }
                  return null;
                },
              ),
              
              // Invisble box
              SizedBox(height: 8),
              TextFormField(
                keyboardType: TextInputType.number,
                controller: secondController,
                decoration: InputDecoration(
                  labelText: "Enter second no",
                  hintText: "e.g 4",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter second no";
                  }
                  return null;
                },
              ),
              SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      setState(() {
                        int first = int.parse(firstController.text);
                        int second = int.parse(secondController.text);
                        result = first + second;
                      });
                    }
                  },
                  child: Text("SUM", style: TextStyle(fontSize: 20)),
                ),
              ),
              SizedBox(height: 8),
              Text("Result : $result", style: TextStyle(fontSize: 20)),
            ],
          ),
        ),
      ),
    );
  }
}