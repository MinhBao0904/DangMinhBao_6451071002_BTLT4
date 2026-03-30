import 'package:flutter/material.dart';
import '../views/survey_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: SurveyView(),
      debugShowCheckedModeBanner: false,
    );
  }
}