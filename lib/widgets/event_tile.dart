import 'package:flutter/material.dart';
import '../models/campus_event.dart';

class EventTile extends StatelessWidget {
  final CampusEvent event;
  final VoidCallback? onTap;
  final VoidCallback? onRemove;
  final bool showLocation;
  final bool compact;

  const EventTile({
    super.key,
    required this.event,
    required this.onTap,
    this.onRemove,
    this.showLocation = true,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        dense: compact,
        visualDensity: compact 
          ? VisualDensity.compact 
          : VisualDensity.standard,
        leading: Icon(Icons.event, color: Theme.of(context).colorScheme.primary),
        title: Text(event.title),
        subtitle: Text(
          showLocation
            ? '${event.date} - ${event.location}'
            : event.date,
          ),
        onTap: onTap,
        trailing: onRemove != null ? IconButton(
          icon: Icon(Icons.delete),
          tooltip: 'Remove ${event.title}',
          onPressed: onRemove,
        ) : null,
      ),
    );
  }
}