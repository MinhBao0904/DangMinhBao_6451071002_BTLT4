import 'package:flutter/material.dart';
import '../views/register_view.dart';

// App chính
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: RegisterView(),
      debugShowCheckedModeBanner: false,
    );
  }
}