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
        title: const Text('Sample Notices'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Sample notices retrieved from a public testing API. '
                'These are not actual campus announcements.',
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

                  // CASE 4: Success
                  final notices = snapshot.data!;
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    itemCount: notices.length,
                    itemBuilder: (context, index) {
                      final notice = notices[index];
                      return Card(
                        child: ListTile(
                          title: Text(notice.title),
                          subtitle: Text(notice.body),
                        ),
                      );
                    },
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
