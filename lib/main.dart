import 'package:flutter/material.dart';
import 'package:front_minya_provider/counter_provider.dart';
import 'package:front_minya_provider/home.dart';
import 'package:front_minya_provider/theme_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CounterProvider()),
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, theProvider, child) => MaterialApp(
          title: 'Flutter Demo',
          theme: ThemeData(
            brightness: theProvider.isDark ? Brightness.dark : Brightness.light,
          ),
          home: const MyHomePage(),
        ),
      ),
    );
  }
}
