import 'package:flutter/material.dart';

class AreaOfCircleScreen extends StatefulWidget {
  const AreaOfCircleScreen({super.key});

  @override
  State<AreaOfCircleScreen> createState() => _AreaOfCircleScreenState();
}

class _AreaOfCircleScreenState extends State<AreaOfCircleScreen> {
  double r = 0;
  double pie = 3.14;
  double result = 0;

  final _formKey = GlobalKey<FormState>();
  final TextEditingController radiusController =
      TextEditingController(text: "0");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("Area of Circle"),
        backgroundColor: Colors.amber.shade700,
        centerTitle: true,
        elevation: 2,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Enter Radius",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 10),

              CustomNumberField(
                controller: radiusController,
                label: "Radius (r)",
                hint: "e.g. 5",
                emptyError: "Radius cannot be empty",
              ),

              const SizedBox(height: 20),

              FullWidthButton(
                text: "Calculate Area",
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    setState(() {
                      r = double.parse(radiusController.text);
                      result = pie * r * r;
                    });
                  }
                },
              ),

              const SizedBox(height: 20),

              ResultBox(result: result),
            ],
          ),
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////////////////////////////
// CUSTOM WIDGETS (Modern UI Design)
//////////////////////////////////////////////////////////////////////////////

class CustomNumberField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final String emptyError;

  const CustomNumberField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.emptyError,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return emptyError;
        }
        final num? parsed = num.tryParse(value);
        if (parsed == null) return "Enter a valid number";
        if (parsed <= 0) return "Value must be greater than 0";
        return null;
      },
    );
  }
}

class FullWidthButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const FullWidthButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.amber.shade700,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 3,
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

class ResultBox extends StatelessWidget {
  final double result;

  const ResultBox({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Text(
        "Result: $result",
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
