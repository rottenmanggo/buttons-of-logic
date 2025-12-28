import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const ButtonsOfLogicPage(),
    );
  }
}

class ButtonsOfLogicPage extends StatefulWidget {
  const ButtonsOfLogicPage({super.key});

  @override
  State<ButtonsOfLogicPage> createState() => _ButtonsOfLogicPageState();
}

class _ButtonsOfLogicPageState extends State<ButtonsOfLogicPage> {
  
  int counter = 0;
  int zero = 0;
  bool isButtonsEnabled = true;

  String get status => counter % 2 == 0 ? "Genap" : "Ganjil";

  List<int> history = [];

  void updateValue(int delta) {
    if (!isButtonsEnabled) return;

    setState(() {
      counter += delta;
      history.insert(0, counter);
      if (history.length > 5) {
        history.removeLast();
      }
      
      if (counter == 0) {
        zero++;
        if (zero >= 3) {
          isButtonsEnabled = false;
          _showDisableDialog();
        }
      }
      // else {
      //   zero = 0;
      // }
    });
  }

  void reset() {
    setState(() {
      counter = 0;
      zero = 0;
      isButtonsEnabled = true;

      history.insert(0, 0);
      if (history.length > 5) {
        history.removeLast();
      }
    });
  }

  void _showDisableDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text("Tombol Dinonaktifkan"),
        content: const Text("Riwayat 0 teelah mencapai 3 kali. Tombol +1 dan -1 dinonaktifkan."),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue[50],
      appBar: AppBar(title: const Text("Muhammad Fachrian - Buttons Of Logic"),
      backgroundColor: Colors.lightBlue[100],
      foregroundColor: Colors.black),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("$counter", style: TextStyle(fontSize: 48)),
            
            Text(status), 

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: isButtonsEnabled ? () => updateValue(-1) : null, child: const Text("-1")),
                const SizedBox(width: 10),
                ElevatedButton(onPressed: isButtonsEnabled ? () => updateValue(1) : null, child: const Text("+1")),
                const SizedBox(width: 10),
                // ElevatedButton(onPressed: () => setState(() {counter = 0;}), child: const Text("Reset")),
              ],
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: reset,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text("Reset"),
            ),

            const SizedBox(height: 30),

            const Text("Riwayat 5 Perubahan Terakhir:"),
            const SizedBox(height: 10),

            Column(
              children: history.isEmpty 
                ? [const Text("-")] 
                : history.map((val) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2.0),
                      child: Text(
                        "Nilai berubah menjadi: $val",
                        style: const TextStyle(fontSize: 16),
                      ),
                    );
                  }).toList(),
            )
          ],
        ),
      ),
    );
  }
}