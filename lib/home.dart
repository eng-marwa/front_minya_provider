import 'package:flutter/material.dart';
import 'package:front_minya_provider/counter_provider.dart';
import 'package:front_minya_provider/even_counter_widget.dart';
import 'package:front_minya_provider/second.dart';
import 'package:front_minya_provider/theme_provider.dart';
import 'package:provider/provider.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Change brightness mode'),
            Consumer<ThemeProvider>(
              builder: (context, theProvider, child) => SwitchListTile(
                value: theProvider.isDark,
                onChanged: (value) => theProvider.toggleTheme(),
                title: Text('Dark/Light'),
              ),
            ),
            SizedBox(height: 30),
            Text('You have pushed the button this many times:'),
            Consumer<CounterProvider>(
              builder: (context, provider, child) => Text(
                '${provider.counter}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Second()),
              ),
              child: Text('Go to Second Page'),
            ),
            SizedBox(height: 20),
            EvenCounterWidget(),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FloatingActionButton(heroTag: 'decrement_home',
            onPressed: () {
              CounterProvider provider = Provider.of<CounterProvider>(
                context,
                listen: false,
              );
              provider.decrement();
            },
            child: Icon(Icons.remove),
          ),
          FloatingActionButton(heroTag: 'increment_home',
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
