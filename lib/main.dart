// main.dart
// Flutter Measures Converter Application
// Author: Your Name
// Description:
// A simple Flutter application that converts
// metric and imperial measurements.

import 'package:flutter/material.dart';

void main() {
  runApp(const MeasuresConverterApp());
}

class MeasuresConverterApp extends StatelessWidget {
  const MeasuresConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Measures Converter',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ConverterHomePage(),
    );
  }
}

class ConverterHomePage extends StatefulWidget {
  const ConverterHomePage({super.key});

  @override
  State<ConverterHomePage> createState() => _ConverterHomePageState();
}

class _ConverterHomePageState extends State<ConverterHomePage> {
  // Controller for input field
  final TextEditingController _valueController = TextEditingController();

  // Dropdown selected values
  String fromUnit = 'meters';
  String toUnit = 'feet';

  // Conversion result
  String result = '';

  // Conversion factors
  final Map<String, double> conversionFactors = {
    'meters': 1.0,
    'kilometers': 1000.0,
    'feet': 0.3048,
    'miles': 1609.34,
    'kilograms': 1.0,
    'pounds': 0.453592,
  };

  // Convert measurements
  void convertMeasurement() {
    double? inputValue = double.tryParse(_valueController.text);

    if (inputValue == null) {
      setState(() {
        result = 'Please enter a valid number';
      });
      return;
    }

    // Convert to base unit
    double valueInBase = inputValue * conversionFactors[fromUnit]!;

    // Convert to target unit
    double convertedValue = valueInBase / conversionFactors[toUnit]!;

    setState(() {
      result =
          '$inputValue $fromUnit are ${convertedValue.toStringAsFixed(3)} $toUnit';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Measures Converter',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // VALUE TITLE
            const SizedBox(height: 20),
            const Center(
              child: Text(
                'Value',
                style: TextStyle(fontSize: 24, color: Colors.grey),
              ),
            ),

            // INPUT FIELD
            TextField(
              controller: _valueController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(hintText: 'Enter value'),
            ),

            const SizedBox(height: 35),

            // FROM TITLE
            const Center(
              child: Text(
                'From',
                style: TextStyle(fontSize: 24, color: Colors.grey),
              ),
            ),

            // FROM DROPDOWN
            DropdownButton<String>(
              isExpanded: true,
              value: fromUnit,
              items: conversionFactors.keys.map((String unit) {
                return DropdownMenuItem<String>(value: unit, child: Text(unit));
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  fromUnit = newValue!;
                });
              },
            ),

            const SizedBox(height: 35),

            // TO TITLE
            const Center(
              child: Text(
                'To',
                style: TextStyle(fontSize: 24, color: Colors.grey),
              ),
            ),

            // TO DROPDOWN
            DropdownButton<String>(
              isExpanded: true,
              value: toUnit,
              items: conversionFactors.keys.map((String unit) {
                return DropdownMenuItem<String>(value: unit, child: Text(unit));
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  toUnit = newValue!;
                });
              },
            ),

            const SizedBox(height: 30),

            // CONVERT BUTTON
            Center(
              child: ElevatedButton(
                onPressed: convertMeasurement,
                child: const Text('Convert', style: TextStyle(fontSize: 20)),
              ),
            ),

            const SizedBox(height: 30),

            // RESULT DISPLAY
            Center(
              child: Text(
                result,
                style: const TextStyle(fontSize: 20, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
