import 'dart:math';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: QuickPick(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class QuickPick extends StatefulWidget {
  const QuickPick({super.key});

  @override
  State<QuickPick> createState() => _QuickPickState();
}

class _QuickPickState extends State<QuickPick> {
  List<String> options = [];
  String result = "Shake your phone to decide!";
  final TextEditingController controller = TextEditingController();
  Random random = Random();

  @override
  void initState() {
    super.initState();

    accelerometerEvents.listen((event) {
      double shake = event.x + event.y + event.z;

      if (shake > 25 && options.isNotEmpty) {
        setState(() {
          result = options[random.nextInt(options.length)];
        });
      }
    });
  }

  void addOption() {
    if (controller.text.isNotEmpty) {
      setState(() {
        options.add(controller.text);
        controller.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("QuickPick"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Enter option",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: addOption,
              child: const Text("Add Option"),
            ),
            const SizedBox(height: 20),
            Text(
              "Options: ${options.join(", ")}",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Text(
              result,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}