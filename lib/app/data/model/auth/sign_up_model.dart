// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class SignUpModel {
  final String username;
  final String email;
  final String phone_number;
  final String password;

  SignUpModel({
    required this.username,
    required this.email,
    required this.phone_number,
    required this.password,
  });

  SignUpModel copyWith({
    String? username,
    String? email,
    String? phone_number,
    String? password,
  }) {
    return SignUpModel(
      username: username ?? this.username,
      email: email ?? this.email,
      phone_number: phone_number ?? this.phone_number,
      password: password ?? this.password,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'username': username,
      'email': email,
      'phone_number': phone_number,
      'password': password,
    };
  }

  factory SignUpModel.fromMap(Map<String, dynamic> map) {
    return SignUpModel(
      username: map['username'] as String,
      email: map['email'] as String,
      phone_number: map['phone_number'] as String,
      password: map['password'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory SignUpModel.fromJson(String source) =>
      SignUpModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'SignUpModel(username: $username, email: $email, phone_number: $phone_number, password: $password)';
  }

  @override
  bool operator ==(covariant SignUpModel other) {
    if (identical(this, other)) return true;

    return other.username == username &&
        other.email == email &&
        other.phone_number == phone_number &&
        other.password == password;
  }

  @override
  int get hashCode {
    return username.hashCode ^
        email.hashCode ^
        phone_number.hashCode ^
        password.hashCode;
  }
}
