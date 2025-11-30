import 'package:flutter/material.dart';

class SimpleInterestScreen extends StatefulWidget {
  const SimpleInterestScreen({super.key});

  @override
  State<SimpleInterestScreen> createState() => _SimpleInterestScreenState();
}

class _SimpleInterestScreenState extends State<SimpleInterestScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController principalController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();

  double result = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Simple Interest Calculator"),
        backgroundColor: const Color.fromARGB(255, 255, 114, 7),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: principalController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Enter Principal",
                  hintText: "e.g 100",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Principal cannot be empty";
                  }
                  if (double.tryParse(value) == null) {
                    return "Enter a valid number";
                  }
                  if (double.parse(value) <= 0) {
                    return "Principal must be greater than 0";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 8),

              TextFormField(
                controller: rateController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Enter Rate (%)",
                  hintText: "e.g 4",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Rate cannot be empty";
                  }
                  if (double.tryParse(value) == null) {
                    return "Enter a valid number";
                  }
                  if (double.parse(value) <= 0) {
                    return "Rate must be greater than 0";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 8),

              TextFormField(
                controller: timeController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Enter Time (years)",
                  hintText: "e.g 2",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Time cannot be empty";
                  }
                  if (double.tryParse(value) == null) {
                    return "Enter a valid number";
                  }
                  if (double.parse(value) <= 0) {
                    return "Time must be greater than 0";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 8),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      setState(() {
                        double p = double.parse(principalController.text);
                        double r = double.parse(rateController.text);
                        double t = double.parse(timeController.text);

                        result = (p * r * t) / 100;
                      });
                    }
                  },
                  child: const Text("Calculate Interest"),
                ),
              ),

              const SizedBox(height: 8),
              Text("Result : $result"),
            ],
          ),
        ),
      ),
    );
  }
}
