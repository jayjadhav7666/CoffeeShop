import 'package:coffee_shop/provider/coffee_provider.dart';
import 'package:coffee_shop/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CoffeeProvider(),
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Coffee Shop',
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
