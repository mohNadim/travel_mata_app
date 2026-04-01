import 'package:travel_mate_app/app/data/model/friend/friend_model.dart';
import 'package:travel_mate_app/app/data/model/notification/notification_model.dart';
import 'package:travel_mate_app/app/data/model/trip/trip_model.dart';

class DemoData {
  static List<TripModel> trips = [
    TripModel(
      id: '1',
      title: 'مغامرة إسطنبول',
      description:
          'رحلة حضرية مليئة بالمقاهي التاريخية، الأسواق، والإطلالات البحرية.',
      price: 420,
      start_date: '2026-05-11',
      end_date: '2026-05-17',
      location: 'إسطنبول',
      transport_type: 'طائرة',
      image_url:
          'https://images.unsplash.com/photo-1527838832700-5059252407fa?auto=format&fit=crop&w=1200&q=80',
      max_seats: 18,
    ),
    TripModel(
      id: '2',
      title: 'هدوء كابادوكيا',
      description:
          'إقامة مريحة مع جولة مناطيد وشروق شمس بين المداخن الصخرية.',
      price: 560,
      start_date: '2026-06-02',
      end_date: '2026-06-07',
      location: 'كابادوكيا',
      transport_type: 'حافلة + طائرة',
      image_url:
          'https://images.unsplash.com/photo-1641128327350-0f54f4b0c2ff?auto=format&fit=crop&w=1200&q=80',
      max_seats: 12,
    ),
    TripModel(
      id: '3',
      title: 'عطلة طرابزون',
      description:
          'طبيعة خضراء، أكواخ جبلية، وأنشطة مناسبة للعائلات والمجموعات.',
      price: 390,
      start_date: '2026-07-15',
      end_date: '2026-07-21',
      location: 'طرابزون',
      transport_type: 'طائرة',
      image_url:
          'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1200&q=80',
      max_seats: 20,
    ),
  ];

  static List<FriendModel> friends = [
    FriendModel(
      id: '17',
      username: 'سارة أحمد',
      email: 'sara@example.com',
      phone_number: '+963944000111',
      category: 'رفيقة سفر',
    ),
    FriendModel(
      id: '23',
      username: 'ياسر خالد',
      email: 'yasser@example.com',
      phone_number: '+963944000222',
      category: 'مغامرات',
    ),
  ];

  static List<NotificationModel> notifications = [
    NotificationModel(
      id: '501',
      title: 'تم تأكيد الحجز',
      body: 'تم تأكيد حجزك لرحلة إسطنبول بنجاح.',
      is_read: false,
      created_at: '2026-03-27 16:10:00',
      data: const {'type': 'booking'},
    ),
    NotificationModel(
      id: '502',
      title: 'طلب صداقة جديد',
      body: 'لديك طلب صداقة جديد من سارة أحمد.',
      is_read: true,
      created_at: '2026-03-26 11:45:00',
      data: const {'type': 'friend_request'},
    ),
  ];
}
