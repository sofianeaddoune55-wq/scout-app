# التطبيق الكشفي (Flutter + Firebase)

## التشغيل
1. `flutter create scout_app` ثم انسخ مجلد `lib/` وملف `pubspec.yaml` فوق الموجودين.
2. أنشئ مشروعاً في https://console.firebase.google.com
3. فعّل Authentication ← Email/Password، وأنشئ Firestore Database.
4. `dart pub global activate flutterfire_cli` ثم `flutterfire configure`
   (يولّد firebase_options.dart ويربط أندرويد/iOS).
5. في `lib/main.dart` اجعلها:
   `await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);`
   مع `import 'firebase_options.dart';`
6. ألصق محتوى `firestore.rules` في تبويب Rules.
7. أول مدير: من Authentication أنشئ مستخدماً، ثم في Firestore أنشئ
   `users/{UID}` بالحقول: `role: "admin"` و `name: "..."`.
8. `flutter pub get && flutter run`

## الاستخدام
- المدير: ينشئ الفرق ثم "قائد جديد" ثم يعيّن القادة على الفرقة.
- القائد: يرى فرقه، يضيف كشافين (مع رقم ولي الأمر)، يسجّل الحضور (حصة/استطلاع/رحلة)، ويرسل واتساب للغائبين.

## ملاحظة
عدّل `defaultCountryCode` في `services/whatsapp_service.dart` حسب بلدك.
