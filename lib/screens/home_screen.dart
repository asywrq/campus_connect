import 'package:flutter/material.dart';

import '../widgets/campus_banner.dart';
import '../widgets/feature_card.dart';
import '../models/campus_event.dart';
import '../widgets/event_tile.dart';
import '../models/campus_view_settings.dart';
import 'enquiry_screen.dart';
import 'event_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  bool _isImportant = false;

  final List<Map<String, String>> _announcements = const [
    {
      'id': 'a1',
      'title': 'Library opening hours',
      'detail': 'Extended access during revision week',
    },
    {
      'id': 'a2',
      'title': 'Campus maintenance',
      'detail': 'Temporary closure of the east entrance',
    },
    {
      'id': 'a3',
      'title': 'Student wellness',
      'detail': 'Wellness activities this Friday',
    },
  ];

  void _toggleImportant() {
    setState(() {
      _isImportant = !_isImportant;
    });
  }

  bool _isEventFavourite = false;

  final List<CampusEvent> _campusEvents = [
    const CampusEvent(
      id: 'e1',
      title: 'KICT Festival',
      date: '10 Oct 2026',
      location: 'KICT Grounds',
    ),
    const CampusEvent(
      id: 'e2',
      title: 'LLM Workshop',
      date: '15 Oct 2026',
      location: 'Lecture Hall 12',
    ),
    const CampusEvent(
      id: 'e3',
      title: 'Taaruf Week',
      date: '20 Oct 2026',
      location: 'SHAS Mosque',
    ),
    const CampusEvent(
      id: 'e4',
      title: 'Convocation Ceremony',
      date: '28 Nov 2026',
      location: 'ICC Hall',
    ),
  ];

  int _eventCounter = 5;
  String _eventQuery = '';

  void _addSampleEvent() {
    setState(() {
      final idNumber = _eventCounter++;
      _campusEvents.add(
        CampusEvent(
          id: 'e$idNumber',
          title: 'Workshop #$idNumber',
          date: '5 Dec 2026',
          location: 'KICT Conference Room',
        ),
      );
    });
  }

  void _removeEvent(String eventId) {
    setState(() {
      _campusEvents.removeWhere((event) => event.id == eventId);
    });
  }

  Future<bool> _confirmSwipeRemove(CampusEvent event) async {
    final answer = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Remove event?'),
        content: Text('Remove ${event.title} from the sample schedule?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    return answer ?? false;
  }

  void _removeBySwipe(CampusEvent event) {
    final originalIndex = _campusEvents.indexWhere(
      (item) => item.id == event.id,
    );
    if (originalIndex < 0) return;

    setState(() => _campusEvents.removeAt(originalIndex));

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${event.title} removed'),
          persist: false,
          duration: const Duration(seconds: 5),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              if (!mounted) return;
              setState(() {
                final position = originalIndex <= _campusEvents.length
                    ? originalIndex
                    : _campusEvents.length;
                _campusEvents.insert(position, event);
              });
            },
          ),
        ),
      );
  }

  void _toggleEventFavourite() {
    setState(() {
      _isEventFavourite = !_isEventFavourite;
    });
  }

  bool _showBanner = true;

  void _toggleBanner() {
    setState(() => _showBanner = !_showBanner);
  }

  bool _checkingUpdates = false;

  Future<void> _checkUpdates() async {
    if (_checkingUpdates) return; //guard clause
    setState(() => _checkingUpdates = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _checkingUpdates = false);
  }

  Future<void> _openEventDetails(CampusEvent event) async {
    final reviewed = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(builder: (_) => EventDetailsScreen(event: event)),
    );
    if (!mounted) return;
    if (reviewed == true) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Reviewed: ${event.title}')));
    }
  }

  final CampusViewSettings _viewSettings = CampusViewSettings();

  @override
  void dispose() {
    _viewSettings.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CampusConnect'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
        actions: [
          IconButton(
            onPressed: _toggleBanner,
            tooltip: _showBanner ? 'Hide campus image' : 'Show campus image',
            icon: Icon(
              _showBanner
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome to CampusConnect',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 8),
                const Text('Your campus information in one place.'),
                const SizedBox(height: 20),
                if (_showBanner) ...[
                  const CampusBanner(
                    imagePath: 'assets/images/campus_background.png',
                    title: 'CampusConnect',
                    subtitle: 'Your campus information in one place.',
                  ),
                  const SizedBox(height: 20),
                ],
                Text(
                  'Explore',
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                FilledButton.icon(
                  onPressed: _checkingUpdates ? null : _checkUpdates,
                  icon: _checkingUpdates
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.sync),
                  label: Text(
                    _checkingUpdates
                        ? 'Checking updates...'
                        : 'Check for updates',
                  ),
                ),
                const SizedBox(height: 12),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isWide = constraints.maxWidth >= 600;
                    final cards = <Widget>[
                      FeatureCard(
                        icon: Icons.campaign_outlined,
                        title: 'Announcements',
                        subtitle: 'Important campus updates',
                        imagePath: 'assets/images/announcements_banner.png',
                        actionIcon: _isImportant
                            ? Icons.star
                            : Icons.star_border,
                        actionLabel: _isImportant
                            ? 'Marked as Important'
                            : 'Mark as Important',
                        onAction: _toggleImportant,
                      ),
                      FeatureCard(
                        icon: Icons.event_outlined,
                        title: 'Campus Events',
                        subtitle: 'Activities and programmes',
                        imagePath: 'assets/images/events_banner.png',
                        actionIcon: _isEventFavourite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        actionLabel: _isEventFavourite
                            ? 'Added to Favourites'
                            : 'Add to Favourites',
                        onAction: _toggleEventFavourite,
                      ),
                      FeatureCard(
                        icon: Icons.person_outline,
                        title: 'My Profile',
                        subtitle: 'Student information',
                      ),
                    ];
                    if (isWide) {
                      return Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: cards[0]),
                              Expanded(child: cards[1]),
                            ],
                          ),
                          cards[2],
                        ],
                      );
                    }
                    return Column(children: cards);
                  },
                ),
                const SizedBox(height: 20),
                Text(
                  'Latest Announcements',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                ListView.builder(
                  itemCount: _announcements.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final item = _announcements[index];
                    return Card(
                      key: ValueKey(item['id']),
                      child: ListTile(
                        leading: const Icon(Icons.notifications_outlined),
                        title: Text(item['title']!),
                        subtitle: Text(item['detail']!),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Selected: ${item['title']}'),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
                const SizedBox(height: 10),
                ListenableBuilder(
                  listenable: _viewSettings,
                  builder: (context, child) {
                    return SwitchListTile(
                      title: const Text('Show event locations'),
                      subtitle: const Text('Applies to Campus Event Schedule'),
                      value: _viewSettings.showLocations,
                      onChanged: (_) => _viewSettings.toggleLocations(),
                    );
                  },
                ),
                const SizedBox(height: 10),
                ListenableBuilder(
                  listenable: _viewSettings,
                  builder: (context, child) {
                    return SwitchListTile(
                      title: const Text('Compact event cards'),
                      subtitle: const Text('Applies to Campus Event Schedule'),
                      value: _viewSettings.compactEvents,
                      onChanged: (_) => _viewSettings.toggleCompactEvents(),
                    );
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Search campus events',
                    hintText: 'Enter an event name',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  textInputAction: TextInputAction.search,
                  onChanged: (value) {
                    setState(() => _eventQuery = value);
                  },
                ),
                const SizedBox(height: 10),
                Text(
                  'Campus Event Schedule',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                FilledButton.tonal(
                  onPressed: _addSampleEvent,
                  child: const Text('Add sample event'),
                ),
                const SizedBox(height: 8),
                if (_campusEvents.isEmpty)
                  const Text('No campus events available')
                else
                  ListenableBuilder(
                    listenable: _viewSettings,
                    builder: (context, child) {
                      final query = _eventQuery.trim().toLowerCase();
                      final visibleEvents = _campusEvents
                          .where(
                            (event) =>
                                event.title.toLowerCase().contains(query),
                          )
                          .toList();

                      if (visibleEvents.isEmpty) {
                        return const Text('No matching events');
                      }

                      return ListView.builder(
                        itemCount: visibleEvents.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final event = visibleEvents[index];
                          return Dismissible(
                            key: ValueKey(event.id),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              color: Theme.of(context)
                                  .colorScheme
                                  .errorContainer,
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.only(right: 20),
                              child: Icon(
                                Icons.delete_outline,
                                color: Theme.of(context)
                                    .colorScheme
                                    .onErrorContainer,
                              ),
                            ),
                            confirmDismiss: (_) => _confirmSwipeRemove(event),
                            onDismissed: (_) => _removeBySwipe(event),
                            child: EventTile(
                              event: event,
                              showLocation: _viewSettings.showLocations,
                              compact: _viewSettings.compactEvents,
                              onTap: () => _openEventDetails(event),
                              onRemove: () => _removeEvent(event.id),
                            ),
                          );
                        },
                      );
                    },
                  ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  icon: const Icon(Icons.contact_support_outlined),
                  label: const Text('Campus Enquiry'),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const EnquiryScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  icon: const Icon(Icons.info_outline),
                  label: const Text('About CampusConnect'),
                  onPressed: () => Navigator.pushNamed(context, '/about'),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  icon: const Icon(Icons.help_outline),
                  label: const Text('Open Campus Guide'),
                  onPressed: () => Navigator.pushNamed(context, '/guide'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
