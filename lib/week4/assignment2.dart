import 'package:flutter/material.dart';
import 'dart:math';

class Assignment2 extends StatefulWidget {
  const Assignment2({super.key});

  @override
  State<Assignment2> createState() => _CalculatorState();
}

class _CalculatorState extends State<Assignment2> {
  final TextEditingController number1Controller = TextEditingController();
  final TextEditingController number2Controller = TextEditingController();

  String message = "";

  bool _isNumeric(String s) => double.tryParse(s.trim()) != null;

  void _sum() {
    final text1 = number1Controller.text.trim();
    final text2 = number2Controller.text.trim();

    if (text1.isEmpty || text2.isEmpty) {
      setState(() => message = "Please input both numbers");
      return;
    }
    if (!_isNumeric(text1) || !_isNumeric(text2)) {
      setState(() => message = "Please input only numbers");
      return;
    }

    final n1 = double.parse(text1);
    final n2 = double.parse(text2);
    final result = n1 + n2;

    setState(() => message = "Result = ${_fmt(result)}");
  }

  void _power() {
    final text1 = number1Controller.text.trim();
    final text2 = number2Controller.text.trim();

    if (text1.isEmpty || text2.isEmpty) {
      setState(() => message = "Please input both numbers");
      return;
    }
    if (!_isNumeric(text1) || !_isNumeric(text2)) {
      setState(() => message = "Please input only numbers");
      return;
    }

    final base = double.parse(text1);
    final exp = double.parse(text2);
    final result = pow(base, exp); // returns num

    setState(() => message = "Result = ${_fmt(result)}");
  }

  void _clear() {
    number1Controller.clear();
    number2Controller.clear();
    setState(() => message = "");
  }

  // Format numbers nicely (e.g., 5.0 -> 5)
  String _fmt(num x) => (x % 1 == 0) ? x.toInt().toString() : x.toString();

  @override
  void dispose() {
    number1Controller.dispose();
    number2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Calculator",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: number1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Number 1",
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: number2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Number 2",
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _sum(),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _sum,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                child: const Text("Sum", style: TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _power,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child:
                    const Text("Power", style: TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _clear,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                child:
                    const Text("Clear", style: TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 16),
            if (message.isNotEmpty)
              Text(
                message,
                style: const TextStyle(fontSize: 16, color: Colors.red),
              ),
          ],
        ),
      ),
    );
  }
}
