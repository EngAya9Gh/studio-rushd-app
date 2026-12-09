// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'رشد ستوديو';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get errorNetwork => 'تعذّر الاتصال. تحقّق من الإنترنت وحاول مجدداً.';

  @override
  String get errorUnknown => 'حدث خطأ غير متوقع. حاول مجدداً.';

  @override
  String get errorServer => 'حدث خطأ في الخادم. حاول بعد قليل.';

  @override
  String errorServerWithRef(String ref) {
    return 'حدث خطأ في الخادم. حاول بعد قليل. رمز الخطأ: $ref';
  }

  @override
  String get errorSessionEnded => 'انتهت جلستك. سجّل الدخول مرة أخرى.';

  @override
  String get errorInvalidCredentials =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة.';

  @override
  String get errorSocialSignInFailed => 'تعذّر تسجيل الدخول. حاول مرة أخرى.';

  @override
  String get errorSignInMethodUnavailable =>
      'طريقة الدخول هذه غير متاحة حالياً.';

  @override
  String get errorAppleEmailMissing =>
      'لم تشارك Apple بريدك الإلكتروني. أزل التطبيق من قائمة تسجيل الدخول في حساب Apple، ثم حاول مجدداً.';

  @override
  String errorInsufficientCredits(String needed, String balance) {
    return 'رصيدك لا يكفي لهذه الخطوة: تحتاج $needed، ورصيدك $balance.';
  }

  @override
  String get errorInsufficientCreditsGeneric => 'رصيدك لا يكفي لهذه الخطوة.';

  @override
  String get errorEmailNotVerified =>
      'فعّل حسابك أولاً من الرابط في رسالة الترحيب التي وصلت إلى بريدك.';

  @override
  String get errorAccountDisabled => 'هذا الحساب موقوف. تواصل مع الدعم.';

  @override
  String get errorAccountPendingDeletion =>
      'هذا الحساب قيد الحذف. سجّل الدخول مجدداً إن أردت الاحتفاظ به.';

  @override
  String get errorReauthenticationRequired =>
      'للمتابعة، أكّد هويتك بكلمة المرور أو بتسجيل الدخول مجدداً.';

  @override
  String get errorPurchaseOtherAccount =>
      'هذا الشراء مسجّل لحساب رشد آخر. سجّل الدخول بالحساب الذي اشتراه.';

  @override
  String get errorPurchaseInvalid =>
      'تعذّر التحقق من عملية الشراء. سنعيد المحاولة لاحقاً.';

  @override
  String get errorStoreDisabled => 'الشراء من داخل التطبيق غير متاح حالياً.';

  @override
  String get errorForbidden => 'لا تملك صلاحية لهذا الإجراء.';

  @override
  String get errorNotFound => 'هذا العنصر لم يعد موجوداً.';

  @override
  String get errorAlreadyExists => 'هذا موجود مسبقاً.';

  @override
  String get errorBusy =>
      'هناك خطوة قيد التنفيذ على هذا العمل. انتظر حتى تنتهي ثم حاول مجدداً.';

  @override
  String get errorConflict =>
      'تغيّرت حالة هذا العمل. حدّث الصفحة وحاول مجدداً.';

  @override
  String get errorTooLarge => 'الملف أكبر من الحجم المسموح.';

  @override
  String get errorValidation => 'راجع الحقول المحددة.';

  @override
  String get errorUpgradeRequired =>
      'يتوفر إصدار أحدث من التطبيق. حدّثه للمتابعة.';

  @override
  String get errorRateLimited =>
      'طلبات كثيرة في وقت قصير. انتظر قليلاً ثم حاول مجدداً.';

  @override
  String get errorDailyLimit => 'استهلكت الحد اليومي. حاول مجدداً غداً.';

  @override
  String get errorLimitReached => 'وصلت إلى الحد الأقصى المسموح لهذا العمل.';

  @override
  String get errorBadRequest =>
      'تعذّر تنفيذ الطلب. راجع البيانات وحاول مجدداً.';

  @override
  String get errorUpstream => 'خدمة خارجية لا تستجيب الآن. حاول بعد قليل.';

  @override
  String get welcomeTitle => 'استوديو علامتك، في جيبك';

  @override
  String get welcomeIntro =>
      'اختر ما تحتاجه، وأجب عن أسئلة قليلة، فتستلم محتوى جاهزاً بهوية علامتك.';

  @override
  String get welcomeStart => 'ابدأ مجاناً';

  @override
  String get welcomeHaveAccount => 'لديّ حساب · تسجيل الدخول';

  @override
  String get welcomeMoreTools => 'وأيضاً: استوديو الفيديو، ومجلات العروض';

  @override
  String get toolDeck => 'عروض تقديمية';

  @override
  String get toolPost => 'منشورات';

  @override
  String get toolShoot => 'صور المنتج';

  @override
  String get toolFilm => 'فيلم العلامة';

  @override
  String get toolPlan => 'خطة تسويقية';

  @override
  String get updateTitle => 'حدّث التطبيق';

  @override
  String get updateBody =>
      'يتوفر إصدار أحدث من رشد ستوديو، ولم يعد هذا الإصدار مدعوماً. حدّث التطبيق من المتجر للمتابعة.';

  @override
  String get signInTitle => 'تسجيل الدخول';

  @override
  String get signInSubtitle => 'أهلاً بعودتك إلى رشد ستوديو.';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get showPassword => 'إظهار كلمة المرور';

  @override
  String get hidePassword => 'إخفاء كلمة المرور';

  @override
  String get forgotPasswordLink => 'نسيت كلمة المرور؟';

  @override
  String get signInButton => 'تسجيل الدخول';

  @override
  String get noAccountPrompt => 'ليس لديك حساب؟';

  @override
  String get createAccountLink => 'أنشئ حساباً';

  @override
  String get signUpTitle => 'أنشئ حسابك';

  @override
  String signUpSubtitle(String credits) {
    return 'يبدأ حسابك برصيد ترحيبي قدره $credits.';
  }

  @override
  String get nameLabel => 'الاسم';

  @override
  String get phoneLabel => 'رقم الجوال';

  @override
  String get companyLabel => 'اسم النشاط';

  @override
  String get optional => '(اختياري)';

  @override
  String get signUpButton => 'أنشئ حسابي';

  @override
  String get haveAccountPrompt => 'لديك حساب؟';

  @override
  String get signInLink => 'سجّل الدخول';

  @override
  String get emailAlreadyRegistered =>
      'يوجد حساب بهذا البريد. سجّل الدخول، أو استعد كلمة المرور إن نسيتها.';

  @override
  String get checkInboxTitle => 'تحقّق من بريدك';

  @override
  String checkInboxBody(String email) {
    return 'أرسلنا رابط التفعيل إلى $email. افتح الرابط، ثم سجّل الدخول.';
  }

  @override
  String get forgotTitle => 'استعادة كلمة المرور';

  @override
  String get forgotSubtitle =>
      'أدخل بريدك، ونرسل لك رابطاً لتعيين كلمة مرور جديدة.';

  @override
  String get forgotButton => 'أرسل الرابط';

  @override
  String get forgotSent =>
      'إن كان لديك حساب بهذا البريد، فستصلك خلال دقائق رسالة فيها الرابط. الرابط صالح لساعة واحدة.';

  @override
  String get validationEmail => 'أدخل بريداً إلكترونياً صحيحاً.';

  @override
  String get validationPasswordRequired => 'أدخل كلمة المرور.';

  @override
  String get validationPasswordShort => 'كلمة المرور 8 أحرف على الأقل.';

  @override
  String get validationPhone =>
      'أدخل رقماً من 8 إلى 15 خانة، ويمكن أن يبدأ بـ +.';

  @override
  String get accountKept => 'ألغينا طلب حذف حسابك، وحسابك باقٍ كما هو.';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get greetingMorning => 'صباح الخير';

  @override
  String get greetingEvening => 'مساء الخير';

  @override
  String get creditsLabel => 'رصيد';

  @override
  String creditsBalance(String credits) {
    return 'رصيدك $credits';
  }

  @override
  String get todayPostReady => 'منشور اليوم في خطتك · جاهز';

  @override
  String get todayPostPending => 'منشور اليوم في خطتك · لم يُصمَّم بعد';

  @override
  String get todayPostPublish => 'انشره';

  @override
  String get todayPostDesign => 'صمّمه';

  @override
  String get noBrandCaption => 'ابدأ من هنا';

  @override
  String get noBrandTitle => 'عرّف علامتك مرة واحدة';

  @override
  String get noBrandAction => 'ابدأ';

  @override
  String get homeWhatToMake => 'ماذا تريد أن تصنع؟';

  @override
  String get homeAllTools => 'شرح كل الأدوات';

  @override
  String get toolDeckTitle => 'العروض التقديمية';

  @override
  String get toolDeckPromise =>
      'اكتب موضوعك أو ارفع ملفاً، واستلم عرضاً كاملاً';

  @override
  String get toolPostTitle => 'منشور سوشيال';

  @override
  String get toolPostPromise => 'من فكرة إلى منشور بصورة ونص';

  @override
  String get toolShootTitle => 'استوديو المنتج';

  @override
  String get toolShootPromise => 'صور إعلانية من صورة واحدة';

  @override
  String get toolVideoTitle => 'استوديو الفيديو';

  @override
  String get toolVideoPromise => 'مونتاج وترجمة ورسوميات لفيديو صوّرته';

  @override
  String get toolFilmTitle => 'فيلم العلامة';

  @override
  String get toolFilmPromise => 'فيلم دعائي بصوت من فكرتك';

  @override
  String get toolPlanTitle => 'الخطة التسويقية';

  @override
  String get toolPlanPromise => 'تقويم محتوى لشهر كامل';

  @override
  String get toolCatalogTitle => 'مجلة العروض';

  @override
  String get toolCatalogPromise => 'مجلة منتجات برابط للمشاركة وملف للطباعة';

  @override
  String get toolBrandTitle => 'هويتي البصرية';

  @override
  String get toolBrandPromise => 'الشعار والألوان والخطوط في كل ما تصنعه';

  @override
  String get tabHome => 'الرئيسية';

  @override
  String get tabLibrary => 'أعمالي';

  @override
  String get tabCreate => 'إنشاء';

  @override
  String get tabCreateHint => 'إنشاء محتوى جديد';

  @override
  String get tabPlan => 'الخطة';

  @override
  String get tabAccount => 'حسابي';

  @override
  String get navigationLabel => 'التنقل الرئيسي';

  @override
  String get comingSoon => 'قريباً في التطبيق.';

  @override
  String get createSubtitle => 'اختر أداة، وسنرشدك خطوة بخطوة';

  @override
  String get close => 'إغلاق';

  @override
  String get createGroupSocial => 'للنشر على منصات التواصل';

  @override
  String get createGroupSell => 'للعرض والبيع';

  @override
  String get createGroupVideo => 'للفيديو';

  @override
  String get createGroupBrand => 'هوية علامتك';

  @override
  String get createPostSummary => 'صورة ونص جاهزان من فكرتك';

  @override
  String get createPlanSummary => 'تقويم محتوى لشهر كامل';

  @override
  String get createDeckSummary => 'عرض كامل من موضوع أو ملف';

  @override
  String get createShootSummary => 'صور إعلانية من صورة واحدة';

  @override
  String get createCatalogSummary => 'منتجاتك وأسعارك في مجلة';

  @override
  String get createFilmSummary => 'من فكرتك أو ملفك، ومعه مخرج';

  @override
  String get createVideoSummary => 'مونتاج وترجمة لفيديو صوّرته';

  @override
  String get createBrandSummary => 'شعارك وألوانك وخطوطك';

  @override
  String priceCredits(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رصيد',
      many: '$count رصيداً',
      few: '$count أرصدة',
      two: 'رصيدان',
      one: 'رصيد واحد',
      zero: 'مجاناً',
    );
    return '$_temp0';
  }

  @override
  String pricePerSlide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رصيد للشريحة',
      many: '$count رصيداً للشريحة',
      few: '$count أرصدة للشريحة',
      two: 'رصيدان للشريحة',
      one: 'رصيد للشريحة',
      zero: 'الشرائح مجانية',
    );
    return '$_temp0';
  }

  @override
  String pricePerPhoto(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رصيد للصورة',
      many: '$count رصيداً للصورة',
      few: '$count أرصدة للصورة',
      two: 'رصيدان للصورة',
      one: 'رصيد للصورة',
      zero: 'الصور مجانية',
    );
    return '$_temp0';
  }

  @override
  String get pricePlanFree => 'الخطة مجانية';

  @override
  String get pricePerStep => 'السعر لكل خطوة';

  @override
  String get brandStartHere => 'ابدأ هنا';

  @override
  String priceFrom(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'من $count رصيد',
      many: 'من $count رصيداً',
      few: 'من $count أرصدة',
      two: 'من رصيدين',
      one: 'من رصيد واحد',
      zero: 'مجاناً',
    );
    return '$_temp0';
  }

  @override
  String get workFilm => 'فيلم';

  @override
  String get workDeck => 'عرض';

  @override
  String get workPost => 'منشور';

  @override
  String get workShoot => 'صور';

  @override
  String get workPlan => 'خطة';

  @override
  String get workCatalog => 'مجلة';

  @override
  String get workVideo => 'فيديو';

  @override
  String get workOther => 'عمل';

  @override
  String get filterAll => 'الكل';

  @override
  String get filterFilms => 'أفلام';

  @override
  String get filterDecks => 'عروض';

  @override
  String get filterPosts => 'منشورات';

  @override
  String get filterShoots => 'صور';

  @override
  String get filterPlans => 'خطط';

  @override
  String get filterVideos => 'فيديو';

  @override
  String get filterCatalogs => 'مجلات';

  @override
  String get stateWorking => 'يُصنع';

  @override
  String get stateWaiting => 'دورك';

  @override
  String get stateFailed => 'تعذّر';

  @override
  String get inProgressWorking => 'يُصنع الآن، وسنُعلمك حين يجهز';

  @override
  String get inProgressWaiting => 'بانتظار مراجعتك لتكمل';

  @override
  String get today => 'اليوم';

  @override
  String get yesterday => 'أمس';

  @override
  String countSlides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شريحة',
      many: '$count شريحة',
      few: '$count شرائح',
      two: 'شريحتان',
      one: 'شريحة واحدة',
    );
    return '$_temp0';
  }

  @override
  String countScenes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مشهد',
      many: '$count مشهداً',
      few: '$count مشاهد',
      two: 'مشهدان',
      one: 'مشهد واحد',
    );
    return '$_temp0';
  }

  @override
  String countPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منشور',
      many: '$count منشوراً',
      few: '$count منشورات',
      two: 'منشوران',
      one: 'منشور واحد',
    );
    return '$_temp0';
  }

  @override
  String countPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صورة',
      many: '$count صورة',
      few: '$count صور',
      two: 'صورتان',
      one: 'صورة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get libraryEmptyTitle => 'لم تصنع شيئاً بعد';

  @override
  String get libraryEmptyBody =>
      'كل ما تصنعه يظهر هنا: العروض والمنشورات والصور والأفلام.';

  @override
  String get libraryEmptyAction => 'اصنع أول عمل';

  @override
  String get libraryEmptyFiltered => 'لا أعمال من هذا النوع بعد';
}
