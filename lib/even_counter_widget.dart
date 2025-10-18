import 'package:flutter/material.dart';
import 'package:front_minya_provider/counter_provider.dart';
import 'package:provider/provider.dart';

class EvenCounterWidget extends StatelessWidget {
  const EvenCounterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Text('${Provider.of<CounterProvider>(context).counter}', style: Theme.of(context).textTheme.headlineMedium);
  }
}
