import 'package:flutter/material.dart';

class CampusGuideScreen extends StatelessWidget {
  const CampusGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Campus Guide')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            Card(
              child: ListTile(
                leading: Icon(Icons.search),
                title: Text('Search campus events'),
                subtitle: Text(
                  'Enter part of an event title to filter the schedule.',
                ),
              ),
            ),
            SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: Icon(Icons.tune),
                title: Text('Adjust display preferences'),
                subtitle: Text(
                  'Toggle event locations and compact cards using the switches.',
                ),
              ),
            ),
            SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: Icon(Icons.swipe_left_outlined),
                title: Text('Manage schedule items'),
                subtitle: Text(
                  'Tap an event to view details, or swipe left to remove with Undo.',
                ),
              ),
            ),
            SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: Icon(Icons.contact_support_outlined),
                title: Text('Send a campus enquiry'),
                subtitle: Text(
                  'Open Campus Enquiry to submit questions about campus services.',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
