import 'package:flutter/material.dart';
import 'common.dart';
import 'e01_page_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Orange ส้ม',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: kOrange,
        useMaterial3: true,
      ),
      home: const E01PageUI(),
    );
  }
}
