import 'package:flutter/material.dart';
class InvalidScreen extends StatefulWidget {
  const InvalidScreen({super.key});

  @override
  State<InvalidScreen> createState() => _InvalidScreenState();
}

class _InvalidScreenState extends State<InvalidScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Invalid Screen"),
      ),
      body: Center(
        child: Text("InvalidScreen"),
      ),
    );
  }
}
