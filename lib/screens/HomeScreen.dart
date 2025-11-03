import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/Counter.dart';

class HomeScreen extends StatefulWidget {
  final String title;
  const HomeScreen({super.key, required this.title});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final counter = context.watch<Counter>();

    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Count : ${counter.counter}', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.read<Counter>().increment(),
              child: const Text("+"),
            ),
            ElevatedButton(
              onPressed: () => context.read<Counter>().decrement(),
              child: const Text("-"),
            ),
            ElevatedButton(
              onPressed: () => context.read<Counter>().reset(),
              child: const Text("Reset"),
            ),
          ],
        ),
      ),
    );
  }
}
