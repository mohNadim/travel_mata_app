// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class LoginModel {
  final String emailOrPhone;
  final String password;
  LoginModel({
    required this.emailOrPhone,
    required this.password,
  });

  LoginModel copyWith({
    String? emailOrPhone,
    String? password,
  }) {
    return LoginModel(
      emailOrPhone: emailOrPhone ?? this.emailOrPhone,
      password: password ?? this.password,
    );
  }

  Map<String, dynamic> toMap() {
    final String normalizedValue = emailOrPhone.trim();
    final bool looksLikeEmail = normalizedValue.contains('@');

    return <String, dynamic>{
      'emailOrPhone': normalizedValue,
      'email': looksLikeEmail ? normalizedValue : '',
      'phone_number': looksLikeEmail ? '' : normalizedValue,
      'phone': looksLikeEmail ? '' : normalizedValue,
      'password': password,
    };
  }

  factory LoginModel.fromMap(Map<String, dynamic> map) {
    return LoginModel(
      emailOrPhone: (map['emailOrPhone'] ?? map['email'] ?? '').toString(),
      password: map['password'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory LoginModel.fromJson(String source) => LoginModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'LoginModel(emailOrPhone: $emailOrPhone, password: $password)';

  @override
  bool operator ==(covariant LoginModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.emailOrPhone == emailOrPhone &&
      other.password == password;
  }

  @override
  int get hashCode => emailOrPhone.hashCode ^ password.hashCode;
}
