import 'package:flutter/material.dart';
import 'package:flutter_lectures/controllers/counter_controller.dart';
import 'package:provider/provider.dart';

class CounterPage extends StatelessWidget {
  CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    print('hello from build');
    return Consumer<CounterController>(
      builder: (context, value, child) {
        return Scaffold(
          appBar: AppBar(title: const Text('Second page')),
          body: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    value.decrement();
                  },
                  child: const Text('Decrement -'),
                ),
                Text(
                  value.counter.toString(),
                  style: const TextStyle(fontSize: 24),
                ),
                ElevatedButton(
                  onPressed: () {
                    value.increment();
                  },
                  child: const Text('Increment +'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
