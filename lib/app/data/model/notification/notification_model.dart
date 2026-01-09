// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class NotificationModel {
  final String id;
  final String title;
  final String body;
  final bool is_read;
  final String? created_at;
  final Map<String, dynamic>? data;

  NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.is_read,
    this.created_at,
    this.data,
  });

  NotificationModel copyWith({
    String? id,
    String? title,
    String? body,
    bool? is_read,
    String? created_at,
    Map<String, dynamic>? data,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      is_read: is_read ?? this.is_read,
      created_at: created_at ?? this.created_at,
      data: data ?? this.data,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'body': body,
      'is_read': is_read,
      'created_at': created_at,
      'data': data,
    };
  }

  factory NotificationModel.fromMap(Map<String, dynamic> map) {
    return NotificationModel(
      id: map['id'].toString(),
      title: map['title'] as String,
      body: map['body'] as String,
      is_read: map['is_read'] as bool,
      created_at:
          map['created_at'] != null ? map['created_at'] as String : null,
      data: map['data'] != null
          ? Map<String, dynamic>.from(map['data'] as Map)
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory NotificationModel.fromJson(String source) =>
      NotificationModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'NotificationModel(id: $id, title: $title, body: $body, is_read: $is_read, created_at: $created_at, data: $data)';

  @override
  bool operator ==(covariant NotificationModel other) {
    if (identical(this, other)) return true;
    return other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
