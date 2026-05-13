import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:statemanagment/providers/provider1.dart';
import 'main.dart';
import 'providers/counter_provider.dart';

class Homescreens extends StatelessWidget {
  const Homescreens({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = Provider.of<CounterProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Provider Counter"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Current Count:", style: TextStyle(fontSize: 20)),
            Text(
              '${counter.count}',
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: counter.increment,
              icon: const Icon(Icons.add),
              label: const Text("Increment"),
            ),
            const SizedBox(height: 10),

            ElevatedButton.icon(
              onPressed: () {
                if (counter.count > 0) counter.decrement();
              },
              icon: const Icon(Icons.remove),
              label: const Text("Decrement"),
            ),
            const SizedBox(height: 10),

            OutlinedButton.icon(
              onPressed: counter.reset,
              icon: const Icon(Icons.add),
              label: const Text("Reset"),
            ),
          ],
        ),
      ),
    );
  }
}
