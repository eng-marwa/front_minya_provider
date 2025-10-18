import 'package:flutter/material.dart';
import 'package:front_minya_provider/counter_provider.dart';
import 'package:provider/provider.dart';

class Second extends StatelessWidget {
  const Second({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('You have pushed the button this many times:'),
            Consumer<CounterProvider>(
              builder: (context, provider, child) => Text(
                '${provider.counter}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Go to Second Page'),
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FloatingActionButton(heroTag: 'decrement_second',
            onPressed: () {
              CounterProvider provider = Provider.of<CounterProvider>(
                context,
                listen: false,
              );
              provider.decrement();
            },
            child: Icon(Icons.remove),
          ),
          FloatingActionButton(heroTag: 'increment_second',
            onPressed: () {
              Provider.of<CounterProvider>(context, listen: false).increment();
            },
            child: Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
