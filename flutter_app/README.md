# تطبيق المهام والديون

مشروع Flutter مخصص لتطبيق Android محلي باللغة العربية. هذا التسليم يقتصر على **المرحلة الأولى (إعداد المشروع)**: يوفّر نقطة تشغيل عربية بسيطة، بنية الملفات، الثيم، الخط، إعدادات Android والحزم اللازمة للمراحل اللاحقة. تحليل النطاق والعلاقات وقواعد الحساب موثق في [`ARCHITECTURE.md`](ARCHITECTURE.md). لم تُنفّذ قاعدة البيانات أو وظائف التطبيق في هذه المرحلة.

## المتطلبات المحلية

- Flutter SDK يتضمن Dart (يوصى بـ Flutter 3.32 أو أحدث / Dart 3.8 أو أحدث).
- Java JDK 17.
- Android SDK وأدوات Android SDK Platform 35 أو ما يوفره إصدار Flutter المستخدم.
- جهاز Android أو محاكي لإجراء تشغيل فعلي.

## أوامر التحقق والتشغيل

من هذا المجلد (`flutter_app/`):

```sh
flutter --version
flutter pub get
flutter analyze
flutter test
flutter run
```

لإنشاء `android/local.properties` وضبط مسارات Flutter وAndroid، استخدم Flutter SDK المثبت محلياً. هذا الملف مستثنى من Git لأنه خاص بكل جهاز.

## الهيكل الحالي

- `lib/main.dart` و`lib/app.dart`: نقطة الدخول وغلاف التطبيق.
- `lib/core/constants/` و`lib/core/theme/`: ألوان وهوية وثيم مركزي.
- `lib/screens/project_setup_screen.dart`: شاشة مؤقتة لاختبار نقطة التشغيل، وستُستبدل عند تطوير الشاشات.
- `lib/database/`, `lib/models/`, `lib/repositories/`, `lib/providers/`, `lib/widgets/`: مجلدات مهيأة للمراحل التالية.
- `assets/fonts/`: خط Cairo المرخّص وفق SIL Open Font License؛ تفاصيل الترخيص في `OFL.txt`.
- `android/`: إعداد Android وGradle Wrapper.

## الحزم المجهزة

`provider` لإدارة الحالة، `sqflite` و`path` لقاعدة SQLite المحلية، `intl` للتنسيق، و`flutter_localizations` لدعم العربية. لم تُحلّ الحزم أو يُنشأ `pubspec.lock` بعد، لأن بيئة التنفيذ المستخدمة لا تحتوي Flutter/Dart.
