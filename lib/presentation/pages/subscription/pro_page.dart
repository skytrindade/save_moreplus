import 'package:flutter/material.dart';

class ProPage extends StatelessWidget {
  const ProPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Go Pro'),
      ),
      body: const Center(
        child: Text('Subscription details here'),
      ),
    );
  }
}