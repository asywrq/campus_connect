import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/campus_notice.dart';

class NoticeService {
  Future<List<CampusNotice>> fetchNotices() async {
    final uri = Uri.https('jsonplaceholder.typicode.com', '/posts', {
      '_limit': '5',
    });

    final response = await http.get(uri).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('HTTP ${response.statusCode}');
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! List) {
      throw const FormatException('Expected a list');
    }
    
    return decoded.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Invalid list item');
      }
      return CampusNotice.fromJson(item);
    }).toList();
  }
}
