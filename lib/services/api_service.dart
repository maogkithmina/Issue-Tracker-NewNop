import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/issue.dart';

class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  // Mock API - using JSONPlaceholder posts and converting to issues
  Future<List<Issue>> fetchMockIssues() async {
    try {
      final response = await http
          .get(Uri.parse('$_baseUrl/posts?_limit=5'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => _convertToIssue(json)).toList();
      } else {
        throw Exception('Failed to load issues');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Issue _convertToIssue(Map<String, dynamic> json) {
    final priorities = ['Low', 'Medium', 'High', 'Critical'];
    final statuses = ['Open', 'In Progress', 'Resolved'];

    return Issue(
      title: json['title'] ?? 'Untitled',
      description: json['body'] ?? 'No description provided',
      status: statuses[json['id'] % statuses.length],
      priority: priorities[json['userId'] % priorities.length],
      assignee: 'User ${json['userId']}',
      createdAt: DateTime.now(),
    );
  }
}
