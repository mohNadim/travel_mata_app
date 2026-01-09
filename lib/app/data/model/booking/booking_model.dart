// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:travel_mate_app/app/data/model/booking/passenger_model.dart';

class BookingModel {
  final String id;
  final String user_id;
  final String trip_id;
  final String status;
  final num total_price;
  final List<PassengerModel> passengers;
  final String? created_at;

  BookingModel({
    required this.id,
    required this.user_id,
    required this.trip_id,
    required this.status,
    required this.total_price,
    required this.passengers,
    this.created_at,
  });

  BookingModel copyWith({
    String? id,
    String? user_id,
    String? trip_id,
    String? status,
    num? total_price,
    List<PassengerModel>? passengers,
    String? created_at,
  }) {
    return BookingModel(
      id: id ?? this.id,
      user_id: user_id ?? this.user_id,
      trip_id: trip_id ?? this.trip_id,
      status: status ?? this.status,
      total_price: total_price ?? this.total_price,
      passengers: passengers ?? this.passengers,
      created_at: created_at ?? this.created_at,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'user_id': user_id,
      'trip_id': trip_id,
      'status': status,
      'total_price': total_price,
      'passengers': passengers.map((x) => x.toMap()).toList(),
      'created_at': created_at,
    };
  }

  factory BookingModel.fromMap(Map<String, dynamic> map) {
    return BookingModel(
      id: map['id'].toString(),
      user_id: map['user_id'].toString(),
      trip_id: map['trip_id'].toString(),
      status: map['status'] as String,
      total_price: map['total_price'] as num,
      passengers: map['passengers'] != null
          ? List<PassengerModel>.from(
              (map['passengers'] as List).map<PassengerModel>(
                (x) => PassengerModel.fromMap(x as Map<String, dynamic>),
              ),
            )
          : <PassengerModel>[],
      created_at:
          map['created_at'] != null ? map['created_at'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory BookingModel.fromJson(String source) =>
      BookingModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'BookingModel(id: $id, user_id: $user_id, trip_id: $trip_id, status: $status, total_price: $total_price, passengers: $passengers, created_at: $created_at)';
  }

  @override
  bool operator ==(covariant BookingModel other) {
    if (identical(this, other)) return true;
    return other.id == id &&
        other.user_id == user_id &&
        other.trip_id == trip_id;
  }

  @override
  int get hashCode => id.hashCode ^ user_id.hashCode ^ trip_id.hashCode;
}
