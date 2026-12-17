class CampusNotice {
  final int id;
  final String title;
  final String body;

  const CampusNotice({
    required this.id,
    required this.title,
    required this.body,
  });
  
  factory CampusNotice.fromJson(Map<String, dynamic> json) {
    if (json['id'] is! int ||
        json['title'] is! String ||
        json['body'] is! String) {
      throw const FormatException('Invalid notice data');
    }
    return CampusNotice(
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }
}
