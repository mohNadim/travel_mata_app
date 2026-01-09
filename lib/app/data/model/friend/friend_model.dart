// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class FriendModel {
  final String id;
  final String username;
  final String email;
  final String phone_number;
  final String? category;

  FriendModel({
    required this.id,
    required this.username,
    required this.email,
    required this.phone_number,
    this.category,
  });

  FriendModel copyWith({
    String? id,
    String? username,
    String? email,
    String? phone_number,
    String? category,
  }) {
    return FriendModel(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      phone_number: phone_number ?? this.phone_number,
      category: category ?? this.category,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'username': username,
      'email': email,
      'phone_number': phone_number,
      'category': category,
    };
  }

  factory FriendModel.fromMap(Map<String, dynamic> map) {
    return FriendModel(
      id: map['id'].toString(),
      username: map['username'] as String,
      email: map['email'] as String,
      phone_number: map['phone_number'] as String,
      category: map['category'] != null ? map['category'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory FriendModel.fromJson(String source) =>
      FriendModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'FriendModel(id: $id, username: $username, email: $email, phone_number: $phone_number, category: $category)';

  @override
  bool operator ==(covariant FriendModel other) {
    if (identical(this, other)) return true;
    return other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
