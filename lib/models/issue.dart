class Issue {
  final int? id;
  final String title;
  final String description;
  final String status;
  final String priority;
  final String? assignee;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Issue({
    this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.priority,
    this.assignee,
    required this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'status': status,
      'priority': priority,
      'assignee': assignee,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  factory Issue.fromMap(Map<String, dynamic> map) {
    return Issue(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      status: map['status'],
      priority: map['priority'],
      assignee: map['assignee'],
      createdAt: DateTime.parse(map['created_at']),
      updatedAt: map['updated_at'] != null
          ? DateTime.parse(map['updated_at'])
          : null,
    );
  }

  Issue copyWith({
    int? id,
    String? title,
    String? description,
    String? status,
    String? priority,
    String? assignee,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Issue(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      assignee: assignee ?? this.assignee,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

enum IssueStatus {
  open('Open'),
  inProgress('In Progress'),
  resolved('Resolved');

  final String displayName;
  const IssueStatus(this.displayName);

  static IssueStatus fromString(String value) {
    return values.firstWhere((e) => e.displayName == value, orElse: () => open);
  }
}

enum IssuePriority {
  low('Low'),
  medium('Medium'),
  high('High'),
  critical('Critical');

  final String displayName;
  const IssuePriority(this.displayName);

  static IssuePriority fromString(String value) {
    return values.firstWhere(
      (e) => e.displayName == value,
      orElse: () => medium,
    );
  }
}
