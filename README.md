# رشد ستوديو · تطبيق الموبايل

تطبيق iOS وAndroid لمنصة رشد ستوديو، مبني بـ Flutter. يعمل على خادم الويب الحالي نفسه، والواجهة بالعربية (RTL) مع دعم الإنجليزية.

## المتطلبات

- Flutter 3.38 (Dart 3.10) أو أحدث
- Xcode 16 أو أحدث لـ iOS، وAndroid SDK 36 لـ Android

## التشغيل لأول مرة

```bash
make setup     # flutter pub get + توليد الكود
make run-dev   # تشغيل على بيئة التطوير
```

في VS Code أو Antigravity: اختر **Rushd Studio (dev)** من قائمة التشغيل (Run and Debug).

> ملفات الكود المولَّد (`*.g.dart`، `*.freezed.dart`، `injection.config.dart`، `lib/l10n/gen/`) لا تُرفع على Git. شغّل `make gen` بعد كل `git pull`، أو `make watch` أثناء العمل.

## البيئات

إعدادات كل بيئة في `env/<env>.json`، وتُمرَّر عند التشغيل بـ `--dart-define-from-file`:

| المفتاح | الوصف |
|---|---|
| `APP_ENV` | `dev` أو `staging` أو `prod` |
| `API_BASE_URL` | عنوان واجهة الاستوديو (API) |
| `ENABLE_NETWORK_LOGS` | طباعة الطلبات في الـ console. لا تعمل في نسخة release أبداً |

العناوين الحالية مؤقتة (`api.example.com`) إلى أن نعتمد عناوين الخادم. لا تضع أسراراً في هذه الملفات: للقيم الخاصة استخدم `env/<env>.local.json`، وهو مستثنى من Git.

## المعمارية

Clean Architecture مقسّمة حسب الميزة (feature-first)، وBLoC لإدارة الحالة:

```
presentation (Widgets + BLoC)  →  domain (UseCases + Entities + Repository contracts)  →  data (Models + DataSources + Repository impl)
```

- **presentation** لا تعرف Dio ولا JSON.
- **domain** Dart خالص: لا Flutter ولا Dio.
- **data** هي الطبقة الوحيدة التي تتكلم مع الشبكة والتخزين.

```
lib/
├── main.dart                 نقطة الدخول
├── bootstrap.dart            تهيئة الأخطاء وBlocObserver والـ DI قبل runApp
├── app/
│   ├── app.dart              MaterialApp.router: الثيم واللغة
│   └── router/               go_router ومسارات التطبيق
├── core/
│   ├── config/               AppConfig من ملفات env
│   ├── di/                   get_it + injectable
│   ├── network/              Dio والـ interceptors
│   ├── error/                Failure وResult وguard() وتحويل أخطاء Dio
│   ├── storage/              حفظ التوكن في Keychain / Keystore
│   ├── usecase/              عقد UseCase
│   ├── bloc/                 AppBlocObserver
│   ├── theme/                الألوان والخطوط والمسافات من التصاميم
│   └── extensions/           context.l10n و context.textTheme ...
├── l10n/arb/                 نصوص الترجمة (app_ar.arb هو المرجع)
└── features/
    └── <feature>/
        ├── data/
        │   ├── datasources/  طلبات Dio، ترمي الأخطاء كما هي
        │   ├── models/       freezed + json_serializable
        │   └── repositories/ تنفيذ العقد، يلفّ كل طلب بـ guard()
        ├── domain/
        │   ├── entities/
        │   ├── repositories/ العقد (abstract interface class)
        │   └── usecases/
        └── presentation/
            ├── bloc/
            ├── pages/
            └── widgets/
```

## قواعد كتابة ميزة جديدة

1. **الأخطاء:** الـ data source يرمي `DioException`، والـ repository يلفّ الطلب بـ `guard(() => ...)` فيعيد `Result<T>` (`Ok` أو `Err(Failure)`). لا `try/catch` داخل الـ BLoC: استخدم `result.fold(...)`. ولعرض رسالة الخطأ للمستخدم: `failure.localizedMessage(context.l10n)`.
2. **حقن الاعتماديات (DI):** الـ BLoC بـ `@injectable` (نسخة جديدة في كل مرة)، والـ repositories والـ data sources بـ `@LazySingleton(as: Contract)`. بعد أي تعديل على الـ annotations شغّل `make gen`.
3. **توفير الـ BLoC:** في المسار أو أعلى الشاشة: `BlocProvider(create: (_) => getIt<XBloc>())`. لا تستدعِ `getIt` داخل الـ widgets العميقة.
4. **الحالة (State):** immutable، بـ `freezed` أو `sealed class` مع `Equatable`. استخدم `buildWhen` / `BlocSelector` لتقليل إعادة البناء.
5. **الواجهة:** لا نصوص مكتوبة مباشرة في الكود: كل نص في `app_ar.arb` و`app_en.arb`. الألوان من `AppColors` أو `colorScheme`، والمسافات من `AppSpacing` و`AppRadius`. استخدم `EdgeInsetsDirectional` و`AlignmentDirectional` حتى يبقى التخطيط صحيحاً في RTL.
6. **الطلبات بلا توكن** (تسجيل الدخول مثلاً): `Options(extra: {AuthInterceptor.skipAuth: true})`.

## المكتبات

| المكتبة | الغرض |
|---|---|
| `flutter_bloc`، `equatable` | إدارة الحالة |
| `get_it`، `injectable` | حقن الاعتماديات |
| `dio`، `pretty_dio_logger` | الشبكة وطباعة الطلبات |
| `go_router` | التنقل |
| `freezed`، `json_serializable` | النماذج والحالات immutable، وتحويل JSON |
| `flutter_secure_storage` | حفظ التوكن بأمان |
| `shared_preferences` | الإعدادات البسيطة |
| `flutter_localizations`، `intl` | الترجمة والتنسيق |
| `flutter_svg` | الأيقونات والرسومات |
| `very_good_analysis` | قواعد تحليل صارمة لنظافة الكود |
| `mocktail` | الـ mocks في الاختبارات |

الخطوط (Readex Pro للعناوين، IBM Plex Sans Arabic للنصوص) مضمّنة في `assets/fonts` مع رخصها (OFL).

## الأوامر

| الأمر | ماذا يفعل |
|---|---|
| `make setup` | تثبيت الحزم وتوليد الكود |
| `make gen` / `make watch` | توليد الكود مرة واحدة / مع كل حفظ |
| `make format` | تنسيق الكود |
| `make analyze` | التحليل، ويفشل عند أي ملاحظة |
| `make test` | تشغيل الاختبارات بإعدادات `env/dev.json` (اختبار الـ DI يحتاجها) |
| `make run-dev` / `run-staging` / `run-prod` | التشغيل على بيئة محددة |
| `make build-apk` / `make build-ipa` | بناء نسخة الإنتاج |

## ملاحظات

- `bloc_test` غير مضاف حالياً: إصداراته المتوافقة تتطلب Dart 3.14 أو أحدث. حتى نرقّي Flutter، تُختبر الـ BLoCs بـ `flutter_test` مباشرة (`expectLater(bloc.stream, emitsInOrder([...]))`).
