import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About CampusConnect')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text('CampusConnect is a learning app for campus information.'),
      ),
    );
  }
}
