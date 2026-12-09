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

للمعاينة السريعة في Chrome: `make run-web`، أو **Rushd Studio (dev, Chrome)**. الخادم يسمح بطلبات المتصفح، فلا حاجة إلى `--disable-web-security`. ويعمل `flutter run` العادي أيضاً بإعدادات `dev`. أما نسخ الإنتاج (release) فتتطلب `--dart-define-from-file` دائماً.

> ملفات الكود المولَّد (`*.g.dart`، `*.freezed.dart`، `injection.config.dart`) لا تُرفع على Git. شغّل `make gen` بعد كل `git pull`، أو `make watch` أثناء العمل.
>
> ملفات الترجمة المولَّدة في `lib/l10n/gen/` مرفوعة على Git، وتُولَّد بالأمر `make l10n` بعد أي تعديل على ملفات `arb`. لا تُضف ملف `l10n.yaml`: وجوده يجعل `flutter run` يعامل هذه الملفات كمخرجات بناء، فيحذفها عند الانتقال بين إعدادات بناء مختلفة (مثل Chrome ثم الاختبارات).

## البيئات

إعدادات كل بيئة في `env/<env>.json`، وتُمرَّر عند التشغيل بـ `--dart-define-from-file`:

| المفتاح | الوصف |
|---|---|
| `APP_ENV` | `dev` أو `staging` أو `prod` |
| `API_BASE_URL` | عنوان الخادم `{BASE}` بلا مسار، مثل `https://host`. التطبيق يضيف `/api/v1` بنفسه |
| `ENABLE_NETWORK_LOGS` | طباعة الطلبات في الـ console. لا تعمل في نسخة release أبداً |

خادم الإنتاج: `https://studio.rushdai.com`. لا يوجد خادم اختبار بعد، لذلك يشير `dev` و`staging` مؤقتاً إلى الإنتاج: أي عملية مدفوعة أثناء التطوير تستهلك رصيداً حقيقياً. لا تضع أسراراً في هذه الملفات: للقيم الخاصة استخدم `env/<env>.local.json`، وهو مستثنى من Git.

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
│   ├── config/               AppConfig من ملفات env، وClientInfo (المنصة والإصدار)
│   ├── di/                   get_it + injectable
│   ├── network/              Dio والـ interceptors والترويسات وApiEvents
│   ├── error/                رموز أخطاء الـ API وFailure وResult وguard()
│   ├── session/              الجلسة: حفظ التوكن وتجديده
│   ├── utils/                محوّلات JSON (أوقات الـ API)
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

## تدفق تشغيل التطبيق

1. `StartupCubit` يقرأ إعدادات الخادم (`GET /app/config`) ويقارن إصدار التطبيق بأقدم إصدار مدعوم.
2. `SessionCubit` يقرأ الجلسة المحفوظة من تشغيل سابق.
3. الـ router (`lib/app/router/app_router.dart`) يتبع حالتهما تلقائياً: شاشة البداية أثناء التحميل (مع زر إعادة المحاولة عند الفشل)، ثم شاشة التحديث الإجباري، أو شاشة الترحيب لغير المسجّلين، أو الرئيسية. لا تنقل المستخدم يدوياً بعد تسجيل الدخول أو خروجه: غيّر حالة `SessionCubit` والـ router يكمل.

اسم الجهاز لترويسة `X-Device-Name` يأتي من قناة صغيرة في `AppDelegate.swift` و`MainActivity.kt`، بدل مكتبة `device_info_plus` التي تتطلب Xcode 26.

## قواعد كتابة ميزة جديدة

1. **الأخطاء:** الـ data source يرمي `DioException`، والـ repository يلفّ الطلب بـ `guard(() => ...)` فيعيد `Result<T>` (`Ok` أو `Err(Failure)`). لا `try/catch` داخل الـ BLoC: استخدم `result.fold(...)`. ولعرض رسالة الخطأ للمستخدم: `failure.localizedMessage(context.l10n)`.
2. **حقن الاعتماديات (DI):** الـ BLoC بـ `@injectable` (نسخة جديدة في كل مرة)، والـ repositories والـ data sources بـ `@LazySingleton(as: Contract)`. بعد أي تعديل على الـ annotations شغّل `make gen`.
3. **توفير الـ BLoC:** في المسار أو أعلى الشاشة: `BlocProvider(create: (_) => getIt<XBloc>())`. لا تستدعِ `getIt` داخل الـ widgets العميقة.
4. **الحالة (State):** immutable، بـ `freezed` أو `sealed class` مع `Equatable`. استخدم `buildWhen` / `BlocSelector` لتقليل إعادة البناء.
5. **الواجهة:** لا نصوص مكتوبة مباشرة في الكود: كل نص في `app_ar.arb` و`app_en.arb`. الألوان من `AppColors` أو `colorScheme`، والمسافات من `AppSpacing` و`AppRadius`. استخدم `EdgeInsetsDirectional` و`AlignmentDirectional` حتى يبقى التخطيط صحيحاً في RTL.
6. **الطلبات العامة** (المعلّمة **public** في الـ API: الدخول، التسجيل، `app/config`...): `Options(extra: AuthInterceptor.public)`.

## التعامل مع الـ API

المرجع: دليل «Rushd Studio Mobile API v1». ما يطبّقه الـ core تلقائياً على كل طلب:

- **المسار والترويسات:** كل طلب يذهب إلى `{BASE}/api/v1` ومعه `X-Client` (`ios` أو `android`) و`X-App-Version`. لا تكتب `/api/v1` في مسارات الـ data sources: اكتب `/home` مثلاً.
- **الجلسة:** `AuthInterceptor` يضيف التوكن، ويجدّده قبل انتهائه بدقيقة، وعند `token_expired` يجدّده ويعيد الطلب مرة واحدة. التجديد طلب واحد في كل مرة مهما تزامنت الطلبات، كما يشترط الخادم. بعد أي تسجيل دخول ناجح، يمرّر الـ repository جواب الدخول إلى `SessionManager.start(json)`.
- **نهاية الجلسة والتحديث الإجباري:** عند `session_ended` وأخواتها تُمسح التوكنات ويُرسل `SessionEnded` على `ApiEvents.stream`، وعند 426 يُرسل `UpgradeRequired`. التطبيق يستمع لهذا الـ stream ليعرض شاشة الدخول أو شاشة التحديث.
- **الأخطاء:** كل جواب خطأ يصير `ApiFailure` فيه `code` من `ApiErrorCode`، مع الحقول الإضافية (`needed` و`balance` و`fieldErrors` و`retryAfter` و`minVersion` و`ref`). لا نعرض `message` القادم من الخادم أبداً لأنه إنجليزي للسجلات: `failure.localizedMessage(l10n)` يعطي نصنا العربي أو الإنجليزي لكل رمز.
- **Idempotency-Key:** كل طلب ينشئ شيئاً أو يستهلك رصيداً يأخذ مفتاحاً يُنشأ لحظة ضغط المستخدم: `final key = IdempotencyKey.generate();`، ويُمرَّر إلى الـ data source الذي يرسله بـ `options: key.options`. لا تنشئ المفتاح داخل الـ data source، لأن إعادة المحاولة يجب أن تستخدم المفتاح نفسه. وعند `request_in_progress` يعيد الـ core الطلب بالمفتاح نفسه تلقائياً.
- **الأوقات:** حقول `DateTime` في النماذج تستخدم `@ApiDateTimeConverter()`، لأن بعض أوقات الخادم تأتي بلا منطقة زمنية وهي UTC.

## المكتبات

| المكتبة | الغرض |
|---|---|
| `flutter_bloc`، `equatable` | إدارة الحالة |
| `get_it`، `injectable` | حقن الاعتماديات |
| `dio`، `pretty_dio_logger` | الشبكة وطباعة الطلبات |
| `go_router` | التنقل |
| `freezed`، `json_serializable` | النماذج والحالات immutable، وتحويل JSON |
| `flutter_secure_storage` | حفظ التوكن بأمان |
| `package_info_plus` | إصدار التطبيق لترويسة `X-App-Version` |
| `uuid` | مفاتيح `Idempotency-Key` |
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
