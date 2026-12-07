import '../json.dart';
import 'user.dart';

class CommentRequest {
  const CommentRequest({required this.text});

  static const maxLength = 5000;

  final String text;

  factory CommentRequest.fromJson(Map<String, dynamic> json) => CommentRequest(text: json['text'] as String);

  Map<String, dynamic> toJson() => {'text': text};
}

class Comment {
  const Comment({
    required this.id,
    required this.taskId,
    required this.text,
    required this.createdAt,
    this.author,
  });

  final String id;
  final String taskId;
  final String text;
  final String createdAt;

  /// Null when the author has been deleted.
  final User? author;

  factory Comment.fromJson(Map<String, dynamic> json) => Comment(
        id: readId(json['id']),
        taskId: readId(json['taskId']),
        text: json['text'] as String,
        createdAt: json['created_at'] as String,
        author: json['author'] == null ? null : User.fromJson((json['author'] as Map).cast<String, dynamic>()),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'taskId': taskId,
        'text': text,
        'created_at': createdAt,
        'author': author?.toJson(),
      };
}
