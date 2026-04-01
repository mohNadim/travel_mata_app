# 📋 API Endpoints Documentation - Travel App

## 📌 Base URL
```
http://localhost:3000/api
```

---

## 🔐 Authentication Endpoints
### Base Path: `/auth`

#### 1. **User Registration**
- **Method**: `POST`
- **Endpoint**: `/auth/register`
- **Description**: تسجيل مستخدم جديد في التطبيق
- **Authentication**: ❌ Not Required
- **Request Body**:
```json
{
  "username": "Ahmed Hassan",
  "email": "ahmed@example.com",
  "phone_number": "0123456789",
  "password": "password123"
}
```
- **Response Success (201)**:
```json
{
  "success": true,
  "message": "User registered successfully",
  "userId": 1
}
```
- **Response Error (400)**:
```json
{
  "success": false,
  "message": "Email or phone already exists"
}
```

---

#### 2. **User Login**
- **Method**: `POST`
- **Endpoint**: `/auth/login`
- **Description**: تسجيل دخول المستخدم والحصول على JWT token
- **Authentication**: ❌ Not Required
- **Request Body**:
```json
{
  "emailOrPhone": "ahmed@example.com",
  "password": "password123"
}
```
- **Response Success (200)**:
```json
{
  "success": true,
  "message": "Login successful",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "username": "Ahmed Hassan",
    "email": "ahmed@example.com",
    "role": "client"
  }
}
```
- **Response Error (401)**:
```json
{
  "success": false,
  "message": "Invalid email/phone or password"
}
```

---

## 🏖️ Trip Endpoints
### Base Path: `/trips`

#### 1. **Get All Trips**
- **Method**: `GET`
- **Endpoint**: `/trips`
- **Description**: عرض جميع الرحلات المتاحة
- **Authentication**: ❌ Not Required
- **Query Parameters**: None
- **Response Success (200)**:
```json
{
  "success": true,
  "trips": [
    {
      "id": 1,
      "title": "رحلة إلى مصر - القاهرة الفرعونية",
      "description": "اكتشف تاريخ مصر العريق والأهرامات",
      "price": 1500,
      "start_date": "2026-04-15",
      "end_date": "2026-04-22",
      "location": "القاهرة، مصر",
      "transport_type": "طائرة",
      "image_url": "https://example.com/cairo.jpg",
      "max_seats": 30,
      "created_at": "2026-03-29T10:00:00Z"
    }
  ]
}
```

---

#### 2. **Get Trip Details**
- **Method**: `GET`
- **Endpoint**: `/trips/:id`
- **Description**: عرض تفاصيل رحلة معينة
- **Authentication**: ❌ Not Required
- **Path Parameters**: 
  - `id` (required): معرف الرحلة
- **Response Success (200)**:
```json
{
  "success": true,
  "trip": {
    "id": 1,
    "title": "رحلة إلى مصر - القاهرة الفرعونية",
    "description": "اكتشف تاريخ مصر العريق والأهرامات والمتاحف",
    "price": 1500,
    "start_date": "2026-04-15",
    "end_date": "2026-04-22",
    "location": "القاهرة، مصر",
    "transport_type": "طائرة",
    "image_url": "https://example.com/cairo.jpg",
    "max_seats": 30,
    "available_seats": 27,
    "created_at": "2026-03-29T10:00:00Z"
  }
}
```
- **Response Error (404)**:
```json
{
  "success": false,
  "message": "Trip not found"
}
```

---

#### 3. **Create New Trip** (Admin Only)
- **Method**: `POST`
- **Endpoint**: `/trips`
- **Description**: إضافة رحلة جديدة (للمسؤولين فقط)
- **Authentication**: ✅ Required (Token) + Admin Role
- **Headers Required**:
```
Authorization: Bearer <JWT_TOKEN>
```
- **Request Body**:
```json
{
  "title": "رحلة إلى تركيا - إسطنبول",
  "description": "استمتع بجمال إسطنبول والمسجد الأزرق",
  "price": 2000,
  "start_date": "2026-05-01",
  "end_date": "2026-05-08",
  "location": "إسطنبول، تركيا",
  "transport_type": "طائرة",
  "image_url": "https://example.com/istanbul.jpg",
  "max_seats": 25
}
```
- **Response Success (201)**:
```json
{
  "success": true,
  "message": "Trip created successfully",
  "tripId": 6
}
```
- **Response Error (403)**:
```json
{
  "success": false,
  "message": "Only admins can create trips"
}
```

---

#### 4. **Update Trip** (Admin Only)
- **Method**: `PUT`
- **Endpoint**: `/trips/:id`
- **Description**: تحديث بيانات رحلة (للمسؤولين فقط)
- **Authentication**: ✅ Required (Token) + Admin Role
- **Headers Required**:
```
Authorization: Bearer <JWT_TOKEN>
```
- **Path Parameters**: 
  - `id` (required): معرف الرحلة
- **Request Body** (يمكن تحديث أي حقل):
```json
{
  "title": "رحلة محدثة",
  "price": 2200,
  "max_seats": 30
}
```
- **Response Success (200)**:
```json
{
  "success": true,
  "message": "Trip updated successfully"
}
```

---

## 🎫 Booking Endpoints
### Base Path: `/bookings`

#### 1. **Initiate Group Booking**
- **Method**: `POST`
- **Endpoint**: `/bookings/group`
- **Description**: بدء عملية حجز جماعي مع الدفع عبر Stripe
- **Authentication**: ✅ Required (Token)
- **Headers Required**:
```
Authorization: Bearer <JWT_TOKEN>
Content-Type: application/json
```
- **Request Body**:
```json
{
  "tripId": 1,
  "passengers": [
    {
      "full_name": "Fatima Ali Mohamed",
      "passport_number": "PAP123456",
      "age": 28
    },
    {
      "full_name": "Hassan Ahmed Mahmoud",
      "passport_number": "PAP654321",
      "age": 35
    }
  ]
}
```
- **Response Success (200)**:
```json
{
  "success": true,
  "message": "Booking initiated, redirecting to payment",
  "clientSecret": "pi_1234567890_secret_XXXXXXXXX",
  "bookingId": 5
}
```
- **Response Error (400)**:
```json
{
  "success": false,
  "message": "Trip not found or not enough available seats"
}
```

---

#### 2. **Payment Webhook** (Stripe)
- **Method**: `POST`
- **Endpoint**: `/bookings/webhook`
- **Description**: استقبال تأكيد الدفع من Stripe
- **Authentication**: ❌ Not Required (أمان عبر Stripe Signature)
- **Note**: هذا الـ endpoint يعالج تلقائياً تأكيد الدفع وتحديث حالة الحجز
- **Stripe Events Handled**:
  - `payment_intent.succeeded`: تحديث الحالة إلى "confirmed"
  - `payment_intent.payment_failed`: تحديث الحالة إلى "failed"

---

## 👫 Friend Endpoints
### Base Path: `/friends`

#### 1. **Search Friend by Phone Number**
- **Method**: `POST`
- **Endpoint**: `/friends/search`
- **Description**: البحث عن مستخدم برقم الهاتف لإضافته كصديق
- **Authentication**: ✅ Required (Token)
- **Headers Required**:
```
Authorization: Bearer <JWT_TOKEN>
```
- **Request Body**:
```json
{
  "phone_number": "0987654321"
}
```
- **Response Success (200)**:
```json
{
  "success": true,
  "user": {
    "id": 2,
    "username": "Fatima Ali",
    "phone_number": "0987654321"
  }
}
```
- **Response Error (404)**:
```json
{
  "success": false,
  "message": "User not found"
}
```

---

#### 2. **Send Friend Request**
- **Method**: `POST`
- **Endpoint**: `/friends/request`
- **Description**: إرسال طلب صداقة لمستخدم
- **Authentication**: ✅ Required (Token)
- **Headers Required**:
```
Authorization: Bearer <JWT_TOKEN>
```
- **Request Body**:
```json
{
  "friendId": 2,
  "category": "travel_buddy"
}
```
- **Categories Available**:
  - `travel_buddy`: رفيق سفر
  - `general`: عام
  - `close_friend`: صديق قريب
- **Response Success (201)**:
```json
{
  "success": true,
  "message": "Friend request sent successfully",
  "requestId": 8
}
```
- **Response Error (400)**:
```json
{
  "success": false,
  "message": "Friendship already exists"
}
```

---

#### 3. **Get Friends List**
- **Method**: `GET`
- **Endpoint**: `/friends/list`
- **Description**: عرض قائمة الأصدقاء المقبولين
- **Authentication**: ✅ Required (Token)
- **Headers Required**:
```
Authorization: Bearer <JWT_TOKEN>
```
- **Response Success (200)**:
```json
{
  "success": true,
  "friends": [
    {
      "friendship_id": 1,
      "user_id": 2,
      "username": "Fatima Ali",
      "phone_number": "0987654321",
      "category": "travel_buddy"
    }
  ]
}
```

---

#### 4. **Respond to Friend Request**
- **Method**: `PUT`
- **Endpoint**: `/friends/respond`
- **Description**: قبول أو رفض طلب صداقة
- **Authentication**: ✅ Required (Token)
- **Headers Required**:
```
Authorization: Bearer <JWT_TOKEN>
```
- **Request Body**:
```json
{
  "requestId": 8,
  "action": "accept"
}
```
- **Action Options**:
  - `accept`: قبول الطلب
  - `reject`: رفض الطلب
- **Response Success (200)**:
```json
{
  "success": true,
  "message": "Friend request accepted"
}
```

---

## 🔔 Notification Endpoints
### Base Path: `/notifications`

#### 1. **Get User Notifications**
- **Method**: `GET`
- **Endpoint**: `/notifications`
- **Description**: الحصول على جميع إشعارات المستخدم
- **Authentication**: ✅ Required (Token)
- **Headers Required**:
```
Authorization: Bearer <JWT_TOKEN>
```
- **Response Success (200)**:
```json
{
  "success": true,
  "notifications": [
    {
      "id": 1,
      "user_id": 1,
      "title": "تأكيد الحجز",
      "message": "تم تأكيد حجزك برحلة القاهرة بنجاح",
      "is_read": false,
      "created_at": "2026-03-29T10:30:00Z"
    }
  ]
}
```

---

#### 2. **Mark Notification as Read**
- **Method**: `PUT`
- **Endpoint**: `/notifications/:id/read`
- **Description**: تحديد الإشعار كـ "تمت قراءته"
- **Authentication**: ✅ Required (Token)
- **Headers Required**:
```
Authorization: Bearer <JWT_TOKEN>
```
- **Path Parameters**: 
  - `id` (required): معرف الإشعار
- **Response Success (200)**:
```json
{
  "success": true,
  "message": "Notification marked as read"
}
```

---

## 🔑 Authorization Details

### JWT Token
- **Location**: Header `Authorization: Bearer <TOKEN>`
- **Type**: Bearer Token
- **Expiration**: عادة 24 ساعة (حسب الإعداد)

### Roles
- **client**: المستخدم العادي (يمكنه الحجز والبحث عن الأصدقاء)
- **admin**: الصلاحيات المسؤول (يمكنه إنشاء وتسديل الرحلات)

---

## 📊 Error Response Codes

| Code | Description |
|------|-------------|
| 200 | ✅ Request successful |
| 201 | ✅ Resource created successfully |
| 400 | ❌ Bad Request - Invalid input |
| 401 | ❌ Unauthorized - Missing or invalid token |
| 403 | ❌ Forbidden - Insufficient permissions |
| 404 | ❌ Not Found - Resource doesn't exist |
| 500 | ❌ Internal Server Error |

---

## 🚀 Quick Start Commands

### Run Dummy Data Script
```bash
node scripts/insert_dummy_data.js
```

### Start Server
```bash
npm start
```

### Development Mode (with nodemon)
```bash
npm run dev
```

---

## 📝 Testing Tips

1. **للتسجيل والدخول**: استخدم البريد الإلكتروني أو رقم الهاتف
2. **للبحث عن الأصدقاء**: استخدم رقم الهاتف الكامل
3. **للحجز الجماعي**: تأكد من أن عدد المسافرين لا يتجاوز الأماكن المتاحة
4. **للطلبات المحمية**: أدرج دائماً الـ Authorization header مع الـ token

---

## 📞 Support
للمزيد من التفاصيل، يرجى مراجعة ملف `API_DOC.md` في مجلد backend.
