import 'package:flutter/material.dart';

import '../models/campus_notice.dart';
import '../services/notice_service.dart';

class NoticeScreen extends StatefulWidget {
  const NoticeScreen({super.key});

  @override
  State<NoticeScreen> createState() => _NoticeScreenState();
}

class _NoticeScreenState extends State<NoticeScreen> {
  final NoticeService _service = NoticeService();
  late Future<List<CampusNotice>> _noticesFuture;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    // Fetch notices once when this screen is first created.
    _noticesFuture = _service.fetchNotices();
  }

  // Fetch the notices again when the user presses Retry.
  void _retry() {
    setState(() {
      _noticesFuture = _service.fetchNotices();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notices'),
        actions: [
          IconButton(
            onPressed: _retry,
            tooltip: 'Refresh notices',
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: TextField(
                decoration: const InputDecoration(
                  labelText: 'Search Notices',
                  hintText: 'Enter a notice title',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.search,
                onChanged: (value) {
                  setState(() => _searchQuery = value);
                },
              ),
            ),
            Expanded(
              child: FutureBuilder<List<CampusNotice>>(
                future: _noticesFuture,
                builder: (context, snapshot) {
                  // CASE 1: Loading
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  // CASE 2: Error
                  if (snapshot.hasError) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('Unable to load sample notices.'),
                          const SizedBox(height: 12),
                          FilledButton(
                            onPressed: _retry,
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  }

                  // CASE 3: Empty
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(
                      child: Text('No sample notices available'),
                    );
                  }

                  // CASE 4: Filter by title
                  final normalizedQuery = _searchQuery.trim().toLowerCase();
                  final filteredNotices = snapshot.data!.where((notice) {
                    if (normalizedQuery.isEmpty) return true;
                    return notice.title.toLowerCase().contains(normalizedQuery);
                  }).toList();
                  final countLabel = filteredNotices.length == 1
                      ? '1 result'
                      : '${filteredNotices.length} results';

                  if (filteredNotices.isEmpty) {
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 4,
                          ),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(countLabel),
                          ),
                        ),
                        const Expanded(
                          child: Center(
                            child: Text('No matching sample notices.'),
                          ),
                        ),
                      ],
                    );
                  }

                  // CASE 5: Success
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(countLabel),
                        ),
                      ),
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          itemCount: filteredNotices.length,
                          itemBuilder: (context, index) {
                            final notice = filteredNotices[index];
                            return Card(
                              child: ListTile(
                                title: Text(
                                  notice.title,
                                  softWrap: true,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                subtitle: Text(notice.body, softWrap: true),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
