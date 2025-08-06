import 'package:flutter/material.dart';
import 'bar_widget.dart';
import 'models.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bar Widget Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const BarInputScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class BarInputScreen extends StatefulWidget {
  const BarInputScreen({super.key});

  @override
  State<BarInputScreen> createState() => _BarInputScreenState();
}

class _BarInputScreenState extends State<BarInputScreen> {
  final TextEditingController _controller = TextEditingController();
  final ValueNotifier<double?> _submittedValueNotifier = ValueNotifier(null);

  final List<RangeSegment> testSegments = [
    RangeSegment(start: 0, end: 30, label: "Dangerous", color: Colors.red),
    RangeSegment(start: 30, end: 40, label: "Moderate", color: Colors.orange),
    RangeSegment(start: 40, end: 60, label: "Ideal", color: Colors.green),
    RangeSegment(start: 60, end: 70, label: "Moderate", color: Colors.orange),
    RangeSegment(start: 70, end: 120, label: "Dangerous", color: Colors.red),
  ];

  void _handleSubmit() {
    final value = double.tryParse(_controller.text);
    if (value != null) {
      _submittedValueNotifier.value = value;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hazard Meter"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Enter value',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _handleSubmit,
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(12),
                  ),
                  child: const Icon(Icons.arrow_forward),
                ),
              ],
            ),
            const SizedBox(height: 40),

            ValueListenableBuilder<double?>(
              valueListenable: _submittedValueNotifier,
              builder: (context, value, _) {
                return BarWidget(
                  segments: testSegments,
                  value: value,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
