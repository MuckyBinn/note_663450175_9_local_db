class Note {

  final int? id;
  final String title;
  final String content;
  final String? tags;
  final DateTime createdAt;
  final DateTime? deadline;

  Note({
    this.id,
    required this.title,
    required this.content,
    this.tags,
    required this.createdAt,
    this.deadline,
  });

  Note copy({
    int? id,
    String? title,
    String? content,
    String? tags,
    DateTime? createdAt,
    DateTime? deadline,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
      deadline: deadline ?? this.deadline,
    );
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'title': title,
    'content': content,
    'tags': tags,
    'createdAt': createdAt.toIso8601String(),
    'deadline': deadline?.toIso8601String(),
  };

  static Note fromJson(Map<String, Object?> json) => Note(
    id: json['id'] as int?,
    title: json['title'] as String,
    content: json['content'] as String,
    tags: json['tags'] as String?,
    createdAt: DateTime.parse(json['createdAt'] as String),
    deadline: json['deadline'] == null
        ? null
        : DateTime.parse(json['deadline'] as String),
  );
}