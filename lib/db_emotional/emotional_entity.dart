import 'package:intl/intl.dart';

class EmotionalEntity {
  int id;
  DateTime createdTime;
  int type;
  String content;

  EmotionalEntity({required this.id, required this.createdTime, required this.type, required this.content});

  factory EmotionalEntity.fromJson(Map<String, dynamic> json) {
    return EmotionalEntity(
      id: json['id'],
      createdTime: DateTime.parse(json['createdTime']),
      type: json['type'],
      content: json['content'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'createdTime': createdTime.toIso8601String(),
      'type': type,
      'content': content,
    };
  }

  String get createdTimeStr => DateFormat('MM/dd/yyyy HH:mm').format(createdTime);
}