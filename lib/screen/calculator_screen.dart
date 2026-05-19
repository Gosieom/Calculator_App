import 'package:flutter/material.dart';
import '../model/calculator_model.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final CalculatorModel calculatorModel = CalculatorModel();

  static const List<String> buttons = [
    'C',
    '*',
    '/',
    '<-',
    '1',
    '2',
    '3',
    '+',
    '4',
    '5',
    '6',
    '-',
    '7',
    '8',
    '9',
    '*',
    '%',
    '0',
    '.',
    '=',
  ];

  String display = '';

  void onButtonPressed(String label) {
    setState(() {
      display = calculatorModel.buttonPressed(label);
    });
  }

  Color getButtonColor(String label) {
    if (label == 'C') {
      return Colors.red.shade100;
    } else if (label == '=') {
      return Colors.blue.shade100;
    } else if (label == '+' ||
        label == '-' ||
        label == '*' ||
        label == '/' ||
        label == '%' ||
        label == '<-') {
      return Colors.orange.shade100;
    } else {
      return const Color(0xFFEDEDED);
    }
  }

  Widget buildCalculatorButton(String label) {
    return ElevatedButton(
      onPressed: () {
        onButtonPressed(label);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: getButtonColor(label),
        foregroundColor: Colors.black,
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7FA),
      appBar: AppBar(
        title: const Text('Calculator App'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        leading: const BackButton(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 80,
              padding: const EdgeInsets.all(12),
              alignment: Alignment.centerRight,
              decoration: BoxDecoration(
                color: const Color(0xFFFAFAFA),
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                display,
                style: const TextStyle(
                  fontSize: 28,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: GridView.count(
                crossAxisCount: 4,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.8,
                children: [
                  for (final label in buttons) buildCalculatorButton(label),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
