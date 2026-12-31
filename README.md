# Yalla Koran ⚽

تطبيق أندرويد (Flutter) مع خادم Node.js + Redis + PostgreSQL + FCM لعرض جدول المباريات اليومي، التحويل التلقائي للتوقيت المحلي، القنوات الرسمية الناقلة، المفضلة والتنبيهات قبل المباراة/الأهداف، وتفاصيل المباراة الكاملة.

## 1. المحتويات (Project Structure)

- **`yalla_koran_logo.jpg`** — الشعار الأصلي للتطبيق (مُحوّل تلقائياً لجميع مقاسات أيقونات أندرويد `mipmap-*`).
- **`mobile/`** — تطبيق Flutter للأندرويد (`Yalla Koran`, جاهز لبناء APK / AAB للنشر على Google Play).
- **`backend/`** — خادم Node.js (Express) مع:
  - محول **API-Football v3** ومحول **Football-Data.org v4** + وضع بيانات تجريبية غنية (Mock Fallback).
  - طبقة **Redis Cache** لحماية حصة الطلبات (مع In-Memory Fallback للتطوير المحلي).
  - قاعدة بيانات **PostgreSQL** لحفظ الأجهزة، رموز FCM، المفضلة، وإعدادات التنبيهات (`backend/db/init.sql`).
  - خدمة **FCM (Firebase Cloud Messaging)** لإرسال تنبيهات قبل المباراة والأهداف.
  - حماية Rate Limiting + `helmet` + سياسة الخصوصية وإعدادات الربح (AdMob / Freemium).
- **`docker-compose.yml`** — تشغيل PostgreSQL + Redis + API بأمر واحد.

## 2. تجربة التطبيق (APK) مباشرة

التطبيق يشتغل **مباشرة بعد التثبيت** بدون الحاجة لإعداد خادم (يستخدم وضع البيانات التجريبية المحلية مع توقيت الهاتف الحقيقي وتفاصيل مباريات حقيقية الشكل للبطولة الاحترافية، دوري أبطال أوروبا، الليغا، البريميرليغ، الدوري الفرنسي، دوري روشن، ودوري أبطال إفريقيا).

وعندما تُشغل الخادم:
1. افتح التطبيق ← **الإعدادات** ← **خادم البيانات (API + Redis)**
2. أدخل رابط الخادم (مثلاً `https://api.yourdomain.com` أو `http://10.0.2.2:4000` للمحاكي)
3. اضغط **حفظ واختبار الاتصال**.

## 3. تشغيل الـ Backend (Docker Compose)

```bash
cp backend/.env.example backend/.env
# عدّل DATA_PROVIDER=api-football وضع API_FOOTBALL_KEY (أو football-data)
docker compose up -d --build
```

تحقق من الصحة والـ Cache:
- `GET http://localhost:4000/api/v1/health`
- `GET http://localhost:4000/api/v1/cache-stats`
- `GET http://localhost:4000/api/v1/matches?date=2026-12-31`
- `GET http://localhost:4000/api/v1/config`
- `GET http://localhost:4000/api/v1/privacy`

## 4. بناء APK أو App Bundle (Google Play)

```bash
cd mobile
flutter pub get
# لبناء APK:
flutter build apk --release
# أو لبناء حزمة Google Play:
flutter build appbundle --release
```

> **ملاحظة قبل النشر في Google Play:**
> 1. قم بإنشاء keystore خاص بك لتوقيع نسخة `release` داخل `mobile/android/app/build.gradle.kts`.
> 2. أضف ملف `google-services.json` الخاص بمشروع Firebase لتفعيل FCM الحقيقي.
> 3. استبدل `admobTestBannerId` في `mobile/lib/core/constants/app_constants.dart` بمعرّف AdMob الحقيقي عند تفعيل `google_mobile_ads`.
> 4. التطبيق لا يبث أي روابط غير رسمية، ويعرض القنوات الرسمية فقط مع شارات فرق هندسية مخصصة احتراماً لحقوق البث والعلامات التجارية.
