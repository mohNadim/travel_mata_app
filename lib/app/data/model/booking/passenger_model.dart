// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class PassengerModel {
  final String full_name;
  final String passport_number;
  final int age;

  PassengerModel({
    required this.full_name,
    required this.passport_number,
    required this.age,
  });

  PassengerModel copyWith({
    String? full_name,
    String? passport_number,
    int? age,
  }) {
    return PassengerModel(
      full_name: full_name ?? this.full_name,
      passport_number: passport_number ?? this.passport_number,
      age: age ?? this.age,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'full_name': full_name,
      'passport_number': passport_number,
      'age': age,
    };
  }

  factory PassengerModel.fromMap(Map<String, dynamic> map) {
    return PassengerModel(
      full_name: map['full_name'] as String,
      passport_number: map['passport_number'] as String,
      age: (map['age'] as num).toInt(),
    );
  }

  String toJson() => json.encode(toMap());

  factory PassengerModel.fromJson(String source) =>
      PassengerModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'PassengerModel(full_name: $full_name, passport_number: $passport_number, age: $age)';

  @override
  bool operator ==(covariant PassengerModel other) {
    if (identical(this, other)) return true;
    return other.full_name == full_name &&
        other.passport_number == passport_number &&
        other.age == age;
  }

  @override
  int get hashCode =>
      full_name.hashCode ^ passport_number.hashCode ^ age.hashCode;
}
