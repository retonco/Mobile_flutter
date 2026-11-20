
import 'package:flutter/material.dart';
import 'get_started.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Be Our Guest',
      home: const GetStartedPage(),
    );
  }
}
