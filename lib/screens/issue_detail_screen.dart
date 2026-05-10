import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/issue.dart';
import '../providers/issue_provider.dart';
import 'issue_form_screen.dart';

class IssueDetailScreen extends StatelessWidget {
  const IssueDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final issue = ModalRoute.of(context)!.settings.arguments as Issue;

    return Scaffold(
      appBar: AppBar(
        title: Text(issue.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => _editIssue(context, issue),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard(issue),
            const SizedBox(height: 16),
            _buildDescriptionCard(issue),
            const SizedBox(height: 16),
            _buildActionButtons(context, issue),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(Issue issue) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Issue Information',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            _buildInfoRow(
              'Status',
              issue.status,
              _getStatusColor(issue.status),
            ),
            const SizedBox(height: 8),
            _buildInfoRow(
              'Priority',
              issue.priority,
              _getPriorityColor(issue.priority),
            ),
            const SizedBox(height: 8),
            if (issue.assignee != null)
              _buildInfoRow('Assignee', issue.assignee!, Colors.blue),
            const SizedBox(height: 8),
            _buildInfoRow('Created', _formatDate(issue.createdAt), Colors.grey),
            if (issue.updatedAt != null)
              _buildInfoRow(
                'Updated',
                _formatDate(issue.updatedAt!),
                Colors.grey,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, Color color) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              value,
              style: TextStyle(color: color, fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDescriptionCard(Issue issue) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Description',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            Text(issue.description, style: const TextStyle(height: 1.5)),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, Issue issue) {
    if (issue.status == 'Resolved') {
      return Card(
        color: Colors.green.shade50,
        child: const Padding(
          padding: EdgeInsets.all(16),
          child: Center(
            child: Text(
              'This issue has been resolved',
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => _markAsResolved(context, issue),
            icon: const Icon(Icons.check_circle),
            label: const Text('Mark as Resolved'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Open':
        return Colors.orange;
      case 'In Progress':
        return Colors.blue;
      case 'Resolved':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'Low':
        return Colors.green;
      case 'Medium':
        return Colors.blue;
      case 'High':
        return Colors.orange;
      case 'Critical':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  void _editIssue(BuildContext context, Issue issue) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => IssueFormScreen(issue: issue)),
    );
    if (result == true && context.mounted) {
      Navigator.pop(context, true);
    }
  }

  void _markAsResolved(BuildContext context, Issue issue) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Resolve Issue'),
        content: const Text(
          'Are you sure you want to mark this issue as resolved?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Resolve'),
          ),
        ],
      ),
    );

    if (confirm == true && context.mounted) {
      final provider = Provider.of<IssueProvider>(context, listen: false);
      await provider.markAsResolved(issue);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Issue marked as resolved')),
        );
        Navigator.pop(context, true);
      }
    }
  }
}
