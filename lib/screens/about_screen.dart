import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/campus_view_settings.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About CampusConnect')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('CampusConnect is a learning app for campus information.'),

            Consumer<CampusViewSettings>(
              builder: (context, settings, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SwitchListTile(
                      title: const Text('Show event locations'),
                      value: settings.showLocations,
                      onChanged: (_) => settings.toggleLocations(),
                    ),
                    
                    SwitchListTile(
                      title: const Text('Compact event cards'),
                      value: settings.compactEvents,
                      onChanged: (_) => settings.toggleCompactEvents(),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
