# وثيقة واجهات برمجة التطبيقات (API)

الملف يصف جميع الـ endpoints الموجودة حاليًا في مشروع `backend`، مع المدخلات المطلوبة، أسماء الحقول، وطرق الاتصال (routes).

ملاحظة عامة:
- المسارات مُثبتة في `server.js` تحت البادئة `/api`.
- للروابط المحمية يجب إرسال هدر `Authorization: Bearer <token>` الناتج من تسجيل الدخول.
- تواريخ البداية والنهاية تُفضَّل أن تكون بصيغة ISO (مثال: `2026-01-09`).

---

## محتويات
- Auth (تسجيل/دخول)
- Trips (رحلات)
- Bookings (حجوزات)
- Friends (أصدقاء)
- Notifications (اشعارات)

---

## 1) Auth

### POST /api/auth/register
- وصف: تسجيل مستخدم جديد.
- Authentication: لا (Public)
- Body (JSON):
  - `username` (string) — مطلوب
  - `email` (string) — مطلوب
  - `phone_number` (string) — مطلوب
  - `password` (string) — مطلوبّz
- نجاح: 201
  - مثال: `{ "message": "تم إنشاء الحساب بنجاح" }`
- أخطاء شائعة: 400 للحقل الناقص أو إذا كان المستخدم موجودًا.


### POST /api/auth/login
- وصف: تسجيل الدخول وإرجاع توكن JWT.
- Authentication: لا (Public)
- Body (JSON):
  - `email` (string) — مطلوب
  - `password` (string) — مطلوب
- نجاح: 200
  - مثال: `{ "token": "<jwt>", "user": { "id": 1, "username": "omar", "role": "user" } }`
- أخطاء شائعة: 400 للحقل الناقص، 404 إذا لم يوجد المستخدم، 400 لكلمة مرور خاطئة.

---

## 2) Trips (الرحلات)

### GET /api/trips
- وصف: جلب قائمة الرحلات (عام — لا يتطلب تسجيل دخول).
- Authentication: لا
- Query params: none
- نجاح: 200
  - مثال: `{ "trips": [ { /* trip object */ } ] }`


### GET /api/trips/:id
- وصف: تفاصيل رحلة معينة.
- Authentication: لا
- Path params:
  - `id` (integer) — معرف الرحلة
- نجاح: 200
  - مثال: `{ "trip": { "id": 5, "title": "...", "price": 100, ... } }`
- أخطاء: 404 إذا لم توجد الرحلة.


### POST /api/trips
- وصف: إضافة رحلة جديدة (Admin only).
- Authentication: نعم (Authorization Bearer token) + يجب أن يكون `role` = admin
- Body (JSON):
  - `title` (string) — مطلوب
  - `description` (string) — اختياري
  - `price` (number) — مطلوب، يجب أن يكون > 0
  - `start_date` (string - date) — مطلوب (يفضل ISO)
  - `end_date` (string - date) — مطلوب
  - `location` (string) — اختياري
  - `transport_type` (string) — اختياري
  - `image_url` (string - URL) — اختياري
  - `max_seats` (integer) — اختياري، إن وُجد يجب أن يكون > 0
- نجاح: 201
  - مثال: `{ "message": "تمت إضافة الرحلة بنجاح.", "tripId": 12 }`


### PUT /api/trips/:id
- وصف: تعديل رحلة (Admin only).
- Authentication: نعم (Admin)
- Path params:
  - `id` (integer) — معرف الرحلة
- Body (JSON): نفس حقول الـ POST أعلاه (يمكن إرسال الحقول المراد تحديثها)
- نجاح: 200 `{ "message": "تم تحديث بيانات الرحلة بنجاح." }`
- أخطاء: 404 إذا لم تُوجد الرحلة أو لم يحدث أي تغيير.

---

## 3) Bookings (الحجوزات)

> ملاحظة مهمة عن Stripe Webhook: الرابط `/api/bookings/webhook` يتلقى `raw` body ويجب أن يكون عامًا (public) ليتمكن Stripe من إرساله. عند اختبار محلي، استخدم أداة مثل `ngrok` لنشر الـ webhook.


### POST /api/bookings/group
- وصف: بدء حجز جماعي وإنشاء PaymentIntent لدى Stripe.
- Authentication: نعم (مستخدم مسجل)
- Body (JSON):
  - `trip_id` (integer) — معرف الرحلة — مطلوب
  - `passengers` (array) — مصفوفة من المسافرين الإضافيين (يمكن أن تكون فارغة) — مطلوب (على الأقل [] )
    - كل عنصر في `passengers` يجب أن يحتوي على الحقول:
      - `full_name` (string) — مطلوب
      - `passport_number` (string) — مطلوب
      - `age` (integer) — مطلوب
- عملية: يتحقق من وجود الرحلة وكفاية المقاعد، يحسب السعر الكلي، ينشئ PaymentIntent، ثم ينشئ سجل حجز ويضيف ركاب الحجز.
- نجاح: 200
  - مثال: `{ "clientSecret": "<stripe_client_secret>", "bookingId": 123, "totalPrice": 250 }`
- أخطاء: 404 إذا لم توجد الرحلة، 400 إذا المقاعد غير كافية.


### POST /api/bookings/webhook
- وصف: استقبال إشعارات من Stripe (مثل `payment_intent.succeeded`).
- Authentication: لا (Stripe سيقوم بإرسال signature header)
- Headers مطلوبة:
  - `Stripe-Signature` (عادة `stripe-signature`) — لتأكيد سلامة الحدث
- Body: raw JSON من Stripe (يجب عدم تحويله تلقائياً إلى JSON قبل التحقق)
- عملية: عند نجاح الدفع (`payment_intent.succeeded`) يحدث تحديث لحالة الحجز ويُرسل إشعار للمستخدم.
- نجاح: 200 `{ "received": true }`

---

## 4) Friends (الأصدقاء)
> ملاحظة: `FriendRoutes` يستخدم `router.use(auth)` لذلك كل الروابط تحتاج توكن صالح.

### POST /api/friends/search
- وصف: البحث عن مستخدم بواسطة رقم الهاتف.
- Authentication: نعم
- Body (JSON):
  - `phone_number` (string) — مطلوب
- نجاح: 200
  - يعيد object المستخدم في حالة العثور عليه.
- أخطاء: 404 إذا لم يوجد.


### POST /api/friends/request
- وصف: إرسال طلب صداقة.
- Authentication: نعم
- Body (JSON):
  - `friend_id` (integer) — معرف المستخدم المستهدف — مطلوب
  - `category` (string) — اختياري (مثال: 'Friends')
- نجاح: 201 `{ "message": "تم إرسال الطلب بنجاح." }`
- العملية ترسل إشعارًا للمستلم.


### GET /api/friends/list
- وصف: إرجاع لائحة الأصدقاء الخاصة بالمستخدم.
- Authentication: نعم
- Query/Body: none
- نجاح: 200 `{ "friends": [ ... ] }`


### PUT /api/friends/respond
- وصف: قبول أو رفض طلب صداقة.
- Authentication: نعم
- Body (JSON):
  - `request_id` (integer) — معرف طلب الصداقة — مطلوب
  - `status` (string) — مطلوب (`accepted` أو `rejected` أو ما يعادله)
  - `sender_id` (integer) — معرف صاحب الطلب (مطلوب لإرسال الإشعار عند القبول)
- نجاح: 200 `{ "message": "تم قبول/رفض الطلب." }`
- أخطاء: 404 إذا لم يوجد الطلب.

---

## 5) Notifications (الإشعارات)

### GET /api/notifications/
- وصف: استرجاع إشعارات المستخدم.
- Authentication: نعم
- نجاح: 200
  - يعيد مصفوفة من الإشعارات (شكل الإشعار مطابق لما يحفظه `NotificationModel`).


### PUT /api/notifications/:id/read
- وصف: تعليم إشعار كمقروء.
- Authentication: نعم
- Path params:
  - `id` (integer) — معرف الإشعار
- نجاح: 200 `{ "message": "تم تحديث حالة الإشعار" }`

---

## رؤوس (Headers) عامة
- `Content-Type: application/json` لمعظم الطلبات باستثناء webhook الذي يجب أن يرسل raw body.
- `Authorization: Bearer <token>` للروابط المحمية.

## ملاحظات تنفيذية / نصائح للاختبار
- عند اختبار Webhook محليًا استخدم `ngrok` أو ما شابه لجعل `/api/bookings/webhook` قابلاً للوصول من Stripe.
- توكن الـ JWT من `POST /api/auth/login` صالح لمدة `1d` حسب إعداد `AuthController`.
- تحقَّق من وجود المتغيرات البيئية التالية في `.env` قبل التشغيل:
  - `JWT_SECRET` (لا بد منه)
  - إعدادات الاتصال بقاعدة البيانات في `src/config/db.js`
  - `STRIPE_SECRET_KEY` و `STRIPE_WEBHOOK_SECRET` لاختبار الدفع وwebhook

---

إذا تريد، أستطيع الآن:
- إضافة أمثلة كاملة (requests/responses) لـ Postman/Insomnia.
- توليد ملف OpenAPI (Swagger) تلقائياً من هذه المواصفات.
- إضافة اختبارات صغيرة (integration tests) تغطي المسارات الأساسية.

أخبرني أي إضافة تريد تنفيذها الآن.