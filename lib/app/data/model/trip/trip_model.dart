// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class TripModel {
  final String id;
  final String title;
  final String description;
  final num price;
  final String start_date;
  final String end_date;
  final String location;
  final String transport_type;
  final String image_url;
  final num? max_seats;

  TripModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.start_date,
    required this.end_date,
    required this.location,
    required this.transport_type,
    required this.image_url,
    this.max_seats,
  });

  TripModel copyWith({
    String? id,
    String? title,
    String? description,
    num? price,
    String? start_date,
    String? end_date,
    String? location,
    String? transport_type,
    String? image_url,
    num? max_seats,
  }) {
    return TripModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      start_date: start_date ?? this.start_date,
      end_date: end_date ?? this.end_date,
      location: location ?? this.location,
      transport_type: transport_type ?? this.transport_type,
      image_url: image_url ?? this.image_url,
      max_seats: max_seats ?? this.max_seats,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'start_date': start_date,
      'end_date': end_date,
      'location': location,
      'transport_type': transport_type,
      'image_url': image_url,
      'max_seats': max_seats,
    };
  }

  factory TripModel.fromMap(Map<String, dynamic> map) {
    return TripModel(
      id: map['id'].toString(),
      title: (map['title'] ?? '').toString(),
      description: (map['description'] ?? '').toString(),
      price: map['price'] is num
          ? map['price'] as num
          : num.tryParse(map['price']?.toString() ?? '') ?? 0,
      start_date: (map['start_date'] ?? '').toString(),
      end_date: (map['end_date'] ?? '').toString(),
      location: (map['location'] ?? '').toString(),
      transport_type: (map['transport_type'] ?? '').toString(),
      image_url: (map['image_url'] ?? '').toString(),
      max_seats: map['max_seats'] != null ? map['max_seats'] as num : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory TripModel.fromJson(String source) =>
      TripModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'TripModel(id: $id, title: $title, description: $description, price: $price, start_date: $start_date, end_date: $end_date, location: $location, transport_type: $transport_type, image_url: $image_url, max_seats: $max_seats)';
  }

  @override
  bool operator ==(covariant TripModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.title == title &&
        other.description == description &&
        other.price == price &&
        other.start_date == start_date &&
        other.end_date == end_date &&
        other.location == location &&
        other.transport_type == transport_type &&
        other.image_url == image_url &&
        other.max_seats == max_seats;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        description.hashCode ^
        price.hashCode ^
        start_date.hashCode ^
        end_date.hashCode ^
        location.hashCode ^
        transport_type.hashCode ^
        image_url.hashCode ^
        max_seats.hashCode;
  }
}
