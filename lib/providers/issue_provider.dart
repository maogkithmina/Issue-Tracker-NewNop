import 'package:flutter/material.dart';
import '../models/issue.dart';
import '../services/database_service.dart';
import '../services/api_service.dart';

class IssueProvider extends ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService.instance;
  final ApiService _apiService = ApiService();

  List<Issue> _issues = [];
  List<Issue> _filteredIssues = [];
  bool _isLoading = false;
  String _errorMessage = '';
  String _searchQuery = '';
  String? _statusFilter;
  String? _priorityFilter;

  List<Issue> get issues => _filteredIssues.isEmpty ? _issues : _filteredIssues;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  int get openCount => _issues.where((i) => i.status == 'Open').length;
  int get inProgressCount =>
      _issues.where((i) => i.status == 'In Progress').length;
  int get resolvedCount => _issues.where((i) => i.status == 'Resolved').length;

  Future<void> loadIssues() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _issues = await _databaseService.getAllIssues();
      if (_issues.isEmpty) {
        await refreshFromApi();
      } else {
        _applyFilters();
      }
      _errorMessage = '';
    } catch (e) {
      _errorMessage = 'Failed to load issues: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshFromApi() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final apiIssues = await _apiService.fetchMockIssues();

      // Clear existing issues and add API issues
      await _databaseService.clearAllIssues();
      _issues.clear();

      for (var issue in apiIssues) {
        final newIssue = await _databaseService.createIssue(issue);
        _issues.add(newIssue);
      }

      _applyFilters();
      _errorMessage = '';
    } catch (e) {
      _errorMessage = 'Failed to refresh from API: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addIssue(Issue issue) async {
    try {
      final newIssue = await _databaseService.createIssue(issue);
      _issues.insert(0, newIssue);
      _applyFilters();
      _errorMessage = '';
    } catch (e) {
      _errorMessage = 'Failed to add issue: $e';
      rethrow;
    }
  }

  Future<void> updateIssue(Issue issue) async {
    try {
      final updatedIssue = await _databaseService.updateIssue(issue);
      final index = _issues.indexWhere((i) => i.id == updatedIssue.id);
      if (index != -1) {
        _issues[index] = updatedIssue;
      }
      _applyFilters();
      _errorMessage = '';
    } catch (e) {
      _errorMessage = 'Failed to update issue: $e';
      rethrow;
    }
  }

  Future<void> markAsResolved(Issue issue) async {
    final updatedIssue = issue.copyWith(
      status: 'Resolved',
      updatedAt: DateTime.now(),
    );
    await updateIssue(updatedIssue);
  }

  void applyFilters(String? query, String? status, String? priority) {
    _searchQuery = query ?? _searchQuery;
    _statusFilter = status;
    _priorityFilter = priority;
    _applyFilters();
  }

  void _applyFilters() {
    _filteredIssues = _issues.where((issue) {
      // Search filter
      if (_searchQuery.isNotEmpty) {
        final query = _searchQuery.toLowerCase();
        if (!issue.title.toLowerCase().contains(query) &&
            !issue.description.toLowerCase().contains(query)) {
          return false;
        }
      }

      // Status filter
      if (_statusFilter != null && _statusFilter != 'All') {
        if (issue.status != _statusFilter) return false;
      }

      // Priority filter
      if (_priorityFilter != null && _priorityFilter != 'All') {
        if (issue.priority != _priorityFilter) return false;
      }

      return true;
    }).toList();
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _statusFilter = null;
    _priorityFilter = null;
    _applyFilters();
  }
}
