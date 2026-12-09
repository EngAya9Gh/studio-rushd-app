import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// App name shown in the task switcher and on the home screen.
  ///
  /// In ar, this message translates to:
  /// **'رشد ستوديو'**
  String get appTitle;

  /// No description provided for @retry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retry;

  /// No description provided for @errorNetwork.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر الاتصال. تحقّق من الإنترنت وحاول مجدداً.'**
  String get errorNetwork;

  /// No description provided for @errorUnknown.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ غير متوقع. حاول مجدداً.'**
  String get errorUnknown;

  /// No description provided for @errorServer.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ في الخادم. حاول بعد قليل.'**
  String get errorServer;

  /// Server error with the 8-character reference support uses to find the log line.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ في الخادم. حاول بعد قليل. رمز الخطأ: {ref}'**
  String errorServerWithRef(String ref);

  /// No description provided for @errorSessionEnded.
  ///
  /// In ar, this message translates to:
  /// **'انتهت جلستك. سجّل الدخول مرة أخرى.'**
  String get errorSessionEnded;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني أو كلمة المرور غير صحيحة.'**
  String get errorInvalidCredentials;

  /// No description provided for @errorSocialSignInFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تسجيل الدخول. حاول مرة أخرى.'**
  String get errorSocialSignInFailed;

  /// No description provided for @errorSignInMethodUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'طريقة الدخول هذه غير متاحة حالياً.'**
  String get errorSignInMethodUnavailable;

  /// No description provided for @errorAppleEmailMissing.
  ///
  /// In ar, this message translates to:
  /// **'لم تشارك Apple بريدك الإلكتروني. أزل التطبيق من قائمة تسجيل الدخول في حساب Apple، ثم حاول مجدداً.'**
  String get errorAppleEmailMissing;

  /// No description provided for @errorInsufficientCredits.
  ///
  /// In ar, this message translates to:
  /// **'رصيدك لا يكفي لهذه الخطوة: تحتاج {needed}، ورصيدك {balance}.'**
  String errorInsufficientCredits(String needed, String balance);

  /// No description provided for @errorInsufficientCreditsGeneric.
  ///
  /// In ar, this message translates to:
  /// **'رصيدك لا يكفي لهذه الخطوة.'**
  String get errorInsufficientCreditsGeneric;

  /// No description provided for @errorEmailNotVerified.
  ///
  /// In ar, this message translates to:
  /// **'فعّل حسابك أولاً من الرابط في رسالة الترحيب التي وصلت إلى بريدك.'**
  String get errorEmailNotVerified;

  /// No description provided for @errorAccountDisabled.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحساب موقوف. تواصل مع الدعم.'**
  String get errorAccountDisabled;

  /// No description provided for @errorAccountPendingDeletion.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحساب قيد الحذف. سجّل الدخول مجدداً إن أردت الاحتفاظ به.'**
  String get errorAccountPendingDeletion;

  /// No description provided for @errorReauthenticationRequired.
  ///
  /// In ar, this message translates to:
  /// **'للمتابعة، أكّد هويتك بكلمة المرور أو بتسجيل الدخول مجدداً.'**
  String get errorReauthenticationRequired;

  /// No description provided for @errorPurchaseOtherAccount.
  ///
  /// In ar, this message translates to:
  /// **'هذا الشراء مسجّل لحساب رشد آخر. سجّل الدخول بالحساب الذي اشتراه.'**
  String get errorPurchaseOtherAccount;

  /// No description provided for @errorPurchaseInvalid.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر التحقق من عملية الشراء. سنعيد المحاولة لاحقاً.'**
  String get errorPurchaseInvalid;

  /// No description provided for @errorStoreDisabled.
  ///
  /// In ar, this message translates to:
  /// **'الشراء من داخل التطبيق غير متاح حالياً.'**
  String get errorStoreDisabled;

  /// No description provided for @errorForbidden.
  ///
  /// In ar, this message translates to:
  /// **'لا تملك صلاحية لهذا الإجراء.'**
  String get errorForbidden;

  /// No description provided for @errorNotFound.
  ///
  /// In ar, this message translates to:
  /// **'هذا العنصر لم يعد موجوداً.'**
  String get errorNotFound;

  /// No description provided for @errorAlreadyExists.
  ///
  /// In ar, this message translates to:
  /// **'هذا موجود مسبقاً.'**
  String get errorAlreadyExists;

  /// No description provided for @errorBusy.
  ///
  /// In ar, this message translates to:
  /// **'هناك خطوة قيد التنفيذ على هذا العمل. انتظر حتى تنتهي ثم حاول مجدداً.'**
  String get errorBusy;

  /// No description provided for @errorConflict.
  ///
  /// In ar, this message translates to:
  /// **'تغيّرت حالة هذا العمل. حدّث الصفحة وحاول مجدداً.'**
  String get errorConflict;

  /// No description provided for @errorTooLarge.
  ///
  /// In ar, this message translates to:
  /// **'الملف أكبر من الحجم المسموح.'**
  String get errorTooLarge;

  /// No description provided for @errorValidation.
  ///
  /// In ar, this message translates to:
  /// **'راجع الحقول المحددة.'**
  String get errorValidation;

  /// No description provided for @errorUpgradeRequired.
  ///
  /// In ar, this message translates to:
  /// **'يتوفر إصدار أحدث من التطبيق. حدّثه للمتابعة.'**
  String get errorUpgradeRequired;

  /// No description provided for @errorRateLimited.
  ///
  /// In ar, this message translates to:
  /// **'طلبات كثيرة في وقت قصير. انتظر قليلاً ثم حاول مجدداً.'**
  String get errorRateLimited;

  /// No description provided for @errorDailyLimit.
  ///
  /// In ar, this message translates to:
  /// **'استهلكت الحد اليومي. حاول مجدداً غداً.'**
  String get errorDailyLimit;

  /// No description provided for @errorLimitReached.
  ///
  /// In ar, this message translates to:
  /// **'وصلت إلى الحد الأقصى المسموح لهذا العمل.'**
  String get errorLimitReached;

  /// No description provided for @errorBadRequest.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تنفيذ الطلب. راجع البيانات وحاول مجدداً.'**
  String get errorBadRequest;

  /// No description provided for @errorUpstream.
  ///
  /// In ar, this message translates to:
  /// **'خدمة خارجية لا تستجيب الآن. حاول بعد قليل.'**
  String get errorUpstream;

  /// No description provided for @welcomeTitle.
  ///
  /// In ar, this message translates to:
  /// **'استوديو علامتك، في جيبك'**
  String get welcomeTitle;

  /// No description provided for @welcomeIntro.
  ///
  /// In ar, this message translates to:
  /// **'اختر ما تحتاجه، وأجب عن أسئلة قليلة، فتستلم محتوى جاهزاً بهوية علامتك.'**
  String get welcomeIntro;

  /// No description provided for @welcomeStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ مجاناً'**
  String get welcomeStart;

  /// No description provided for @welcomeHaveAccount.
  ///
  /// In ar, this message translates to:
  /// **'لديّ حساب · تسجيل الدخول'**
  String get welcomeHaveAccount;

  /// No description provided for @welcomeMoreTools.
  ///
  /// In ar, this message translates to:
  /// **'وأيضاً: استوديو الفيديو، ومجلات العروض'**
  String get welcomeMoreTools;

  /// No description provided for @toolDeck.
  ///
  /// In ar, this message translates to:
  /// **'عروض تقديمية'**
  String get toolDeck;

  /// No description provided for @toolPost.
  ///
  /// In ar, this message translates to:
  /// **'منشورات'**
  String get toolPost;

  /// No description provided for @toolShoot.
  ///
  /// In ar, this message translates to:
  /// **'صور المنتج'**
  String get toolShoot;

  /// No description provided for @toolFilm.
  ///
  /// In ar, this message translates to:
  /// **'فيلم العلامة'**
  String get toolFilm;

  /// No description provided for @toolPlan.
  ///
  /// In ar, this message translates to:
  /// **'خطة تسويقية'**
  String get toolPlan;

  /// No description provided for @updateTitle.
  ///
  /// In ar, this message translates to:
  /// **'حدّث التطبيق'**
  String get updateTitle;

  /// No description provided for @updateBody.
  ///
  /// In ar, this message translates to:
  /// **'يتوفر إصدار أحدث من رشد ستوديو، ولم يعد هذا الإصدار مدعوماً. حدّث التطبيق من المتجر للمتابعة.'**
  String get updateBody;

  /// No description provided for @signInTitle.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get signInTitle;

  /// No description provided for @signInSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بعودتك إلى رشد ستوديو.'**
  String get signInSubtitle;

  /// No description provided for @emailLabel.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get passwordLabel;

  /// No description provided for @showPassword.
  ///
  /// In ar, this message translates to:
  /// **'إظهار كلمة المرور'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In ar, this message translates to:
  /// **'إخفاء كلمة المرور'**
  String get hidePassword;

  /// No description provided for @forgotPasswordLink.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور؟'**
  String get forgotPasswordLink;

  /// No description provided for @signInButton.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get signInButton;

  /// No description provided for @noAccountPrompt.
  ///
  /// In ar, this message translates to:
  /// **'ليس لديك حساب؟'**
  String get noAccountPrompt;

  /// No description provided for @createAccountLink.
  ///
  /// In ar, this message translates to:
  /// **'أنشئ حساباً'**
  String get createAccountLink;

  /// No description provided for @signUpTitle.
  ///
  /// In ar, this message translates to:
  /// **'أنشئ حسابك'**
  String get signUpTitle;

  /// No description provided for @signUpSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'يبدأ حسابك برصيد ترحيبي قدره {credits}.'**
  String signUpSubtitle(String credits);

  /// No description provided for @nameLabel.
  ///
  /// In ar, this message translates to:
  /// **'الاسم'**
  String get nameLabel;

  /// No description provided for @phoneLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم الجوال'**
  String get phoneLabel;

  /// No description provided for @companyLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم النشاط'**
  String get companyLabel;

  /// No description provided for @optional.
  ///
  /// In ar, this message translates to:
  /// **'(اختياري)'**
  String get optional;

  /// No description provided for @signUpButton.
  ///
  /// In ar, this message translates to:
  /// **'أنشئ حسابي'**
  String get signUpButton;

  /// No description provided for @haveAccountPrompt.
  ///
  /// In ar, this message translates to:
  /// **'لديك حساب؟'**
  String get haveAccountPrompt;

  /// No description provided for @signInLink.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول'**
  String get signInLink;

  /// No description provided for @emailAlreadyRegistered.
  ///
  /// In ar, this message translates to:
  /// **'يوجد حساب بهذا البريد. سجّل الدخول، أو استعد كلمة المرور إن نسيتها.'**
  String get emailAlreadyRegistered;

  /// No description provided for @checkInboxTitle.
  ///
  /// In ar, this message translates to:
  /// **'تحقّق من بريدك'**
  String get checkInboxTitle;

  /// No description provided for @checkInboxBody.
  ///
  /// In ar, this message translates to:
  /// **'أرسلنا رابط التفعيل إلى {email}. افتح الرابط، ثم سجّل الدخول.'**
  String checkInboxBody(String email);

  /// No description provided for @forgotTitle.
  ///
  /// In ar, this message translates to:
  /// **'استعادة كلمة المرور'**
  String get forgotTitle;

  /// No description provided for @forgotSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أدخل بريدك، ونرسل لك رابطاً لتعيين كلمة مرور جديدة.'**
  String get forgotSubtitle;

  /// No description provided for @forgotButton.
  ///
  /// In ar, this message translates to:
  /// **'أرسل الرابط'**
  String get forgotButton;

  /// No description provided for @forgotSent.
  ///
  /// In ar, this message translates to:
  /// **'إن كان لديك حساب بهذا البريد، فستصلك خلال دقائق رسالة فيها الرابط. الرابط صالح لساعة واحدة.'**
  String get forgotSent;

  /// No description provided for @validationEmail.
  ///
  /// In ar, this message translates to:
  /// **'أدخل بريداً إلكترونياً صحيحاً.'**
  String get validationEmail;

  /// No description provided for @validationPasswordRequired.
  ///
  /// In ar, this message translates to:
  /// **'أدخل كلمة المرور.'**
  String get validationPasswordRequired;

  /// No description provided for @validationPasswordShort.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور 8 أحرف على الأقل.'**
  String get validationPasswordShort;

  /// No description provided for @validationPhone.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رقماً من 8 إلى 15 خانة، ويمكن أن يبدأ بـ +.'**
  String get validationPhone;

  /// No description provided for @accountKept.
  ///
  /// In ar, this message translates to:
  /// **'ألغينا طلب حذف حسابك، وحسابك باقٍ كما هو.'**
  String get accountKept;

  /// No description provided for @signOut.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get signOut;

  /// No description provided for @greetingMorning.
  ///
  /// In ar, this message translates to:
  /// **'صباح الخير'**
  String get greetingMorning;

  /// No description provided for @greetingEvening.
  ///
  /// In ar, this message translates to:
  /// **'مساء الخير'**
  String get greetingEvening;

  /// No description provided for @creditsLabel.
  ///
  /// In ar, this message translates to:
  /// **'رصيد'**
  String get creditsLabel;

  /// No description provided for @creditsBalance.
  ///
  /// In ar, this message translates to:
  /// **'رصيدك {credits}'**
  String creditsBalance(String credits);

  /// No description provided for @todayPostReady.
  ///
  /// In ar, this message translates to:
  /// **'منشور اليوم في خطتك · جاهز'**
  String get todayPostReady;

  /// No description provided for @todayPostPending.
  ///
  /// In ar, this message translates to:
  /// **'منشور اليوم في خطتك · لم يُصمَّم بعد'**
  String get todayPostPending;

  /// No description provided for @todayPostPublish.
  ///
  /// In ar, this message translates to:
  /// **'انشره'**
  String get todayPostPublish;

  /// No description provided for @todayPostDesign.
  ///
  /// In ar, this message translates to:
  /// **'صمّمه'**
  String get todayPostDesign;

  /// No description provided for @noBrandCaption.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ من هنا'**
  String get noBrandCaption;

  /// No description provided for @noBrandTitle.
  ///
  /// In ar, this message translates to:
  /// **'عرّف علامتك مرة واحدة'**
  String get noBrandTitle;

  /// No description provided for @noBrandAction.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ'**
  String get noBrandAction;

  /// No description provided for @homeWhatToMake.
  ///
  /// In ar, this message translates to:
  /// **'ماذا تريد أن تصنع؟'**
  String get homeWhatToMake;

  /// No description provided for @homeAllTools.
  ///
  /// In ar, this message translates to:
  /// **'شرح كل الأدوات'**
  String get homeAllTools;

  /// No description provided for @toolDeckTitle.
  ///
  /// In ar, this message translates to:
  /// **'العروض التقديمية'**
  String get toolDeckTitle;

  /// No description provided for @toolDeckPromise.
  ///
  /// In ar, this message translates to:
  /// **'اكتب موضوعك أو ارفع ملفاً، واستلم عرضاً كاملاً'**
  String get toolDeckPromise;

  /// No description provided for @toolPostTitle.
  ///
  /// In ar, this message translates to:
  /// **'منشور سوشيال'**
  String get toolPostTitle;

  /// No description provided for @toolPostPromise.
  ///
  /// In ar, this message translates to:
  /// **'من فكرة إلى منشور بصورة ونص'**
  String get toolPostPromise;

  /// No description provided for @toolShootTitle.
  ///
  /// In ar, this message translates to:
  /// **'استوديو المنتج'**
  String get toolShootTitle;

  /// No description provided for @toolShootPromise.
  ///
  /// In ar, this message translates to:
  /// **'صور إعلانية من صورة واحدة'**
  String get toolShootPromise;

  /// No description provided for @toolVideoTitle.
  ///
  /// In ar, this message translates to:
  /// **'استوديو الفيديو'**
  String get toolVideoTitle;

  /// No description provided for @toolVideoPromise.
  ///
  /// In ar, this message translates to:
  /// **'مونتاج وترجمة ورسوميات لفيديو صوّرته'**
  String get toolVideoPromise;

  /// No description provided for @toolFilmTitle.
  ///
  /// In ar, this message translates to:
  /// **'فيلم العلامة'**
  String get toolFilmTitle;

  /// No description provided for @toolFilmPromise.
  ///
  /// In ar, this message translates to:
  /// **'فيلم دعائي بصوت من فكرتك'**
  String get toolFilmPromise;

  /// No description provided for @toolPlanTitle.
  ///
  /// In ar, this message translates to:
  /// **'الخطة التسويقية'**
  String get toolPlanTitle;

  /// No description provided for @toolPlanPromise.
  ///
  /// In ar, this message translates to:
  /// **'تقويم محتوى لشهر كامل'**
  String get toolPlanPromise;

  /// No description provided for @toolCatalogTitle.
  ///
  /// In ar, this message translates to:
  /// **'مجلة العروض'**
  String get toolCatalogTitle;

  /// No description provided for @toolCatalogPromise.
  ///
  /// In ar, this message translates to:
  /// **'مجلة منتجات برابط للمشاركة وملف للطباعة'**
  String get toolCatalogPromise;

  /// No description provided for @toolBrandTitle.
  ///
  /// In ar, this message translates to:
  /// **'هويتي البصرية'**
  String get toolBrandTitle;

  /// No description provided for @toolBrandPromise.
  ///
  /// In ar, this message translates to:
  /// **'الشعار والألوان والخطوط في كل ما تصنعه'**
  String get toolBrandPromise;

  /// No description provided for @tabHome.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get tabHome;

  /// No description provided for @tabLibrary.
  ///
  /// In ar, this message translates to:
  /// **'أعمالي'**
  String get tabLibrary;

  /// No description provided for @tabCreate.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء'**
  String get tabCreate;

  /// No description provided for @tabCreateHint.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء محتوى جديد'**
  String get tabCreateHint;

  /// No description provided for @tabPlan.
  ///
  /// In ar, this message translates to:
  /// **'الخطة'**
  String get tabPlan;

  /// No description provided for @tabAccount.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get tabAccount;

  /// No description provided for @navigationLabel.
  ///
  /// In ar, this message translates to:
  /// **'التنقل الرئيسي'**
  String get navigationLabel;

  /// No description provided for @comingSoon.
  ///
  /// In ar, this message translates to:
  /// **'قريباً في التطبيق.'**
  String get comingSoon;

  /// No description provided for @createSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر أداة، وسنرشدك خطوة بخطوة'**
  String get createSubtitle;

  /// No description provided for @close.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get close;

  /// No description provided for @createGroupSocial.
  ///
  /// In ar, this message translates to:
  /// **'للنشر على منصات التواصل'**
  String get createGroupSocial;

  /// No description provided for @createGroupSell.
  ///
  /// In ar, this message translates to:
  /// **'للعرض والبيع'**
  String get createGroupSell;

  /// No description provided for @createGroupVideo.
  ///
  /// In ar, this message translates to:
  /// **'للفيديو'**
  String get createGroupVideo;

  /// No description provided for @createGroupBrand.
  ///
  /// In ar, this message translates to:
  /// **'هوية علامتك'**
  String get createGroupBrand;

  /// No description provided for @createPostSummary.
  ///
  /// In ar, this message translates to:
  /// **'صورة ونص جاهزان من فكرتك'**
  String get createPostSummary;

  /// No description provided for @createPlanSummary.
  ///
  /// In ar, this message translates to:
  /// **'تقويم محتوى لشهر كامل'**
  String get createPlanSummary;

  /// No description provided for @createDeckSummary.
  ///
  /// In ar, this message translates to:
  /// **'عرض كامل من موضوع أو ملف'**
  String get createDeckSummary;

  /// No description provided for @createShootSummary.
  ///
  /// In ar, this message translates to:
  /// **'صور إعلانية من صورة واحدة'**
  String get createShootSummary;

  /// No description provided for @createCatalogSummary.
  ///
  /// In ar, this message translates to:
  /// **'منتجاتك وأسعارك في مجلة'**
  String get createCatalogSummary;

  /// No description provided for @createFilmSummary.
  ///
  /// In ar, this message translates to:
  /// **'من فكرتك أو ملفك، ومعه مخرج'**
  String get createFilmSummary;

  /// No description provided for @createVideoSummary.
  ///
  /// In ar, this message translates to:
  /// **'مونتاج وترجمة لفيديو صوّرته'**
  String get createVideoSummary;

  /// No description provided for @createBrandSummary.
  ///
  /// In ar, this message translates to:
  /// **'شعارك وألوانك وخطوطك'**
  String get createBrandSummary;

  /// A price in credits, with Arabic number agreement.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{مجاناً} =1{رصيد واحد} =2{رصيدان} few{{count} أرصدة} many{{count} رصيداً} other{{count} رصيد}}'**
  String priceCredits(num count);

  /// No description provided for @pricePerSlide.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{الشرائح مجانية} =1{رصيد للشريحة} =2{رصيدان للشريحة} few{{count} أرصدة للشريحة} many{{count} رصيداً للشريحة} other{{count} رصيد للشريحة}}'**
  String pricePerSlide(num count);

  /// No description provided for @pricePerPhoto.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{الصور مجانية} =1{رصيد للصورة} =2{رصيدان للصورة} few{{count} أرصدة للصورة} many{{count} رصيداً للصورة} other{{count} رصيد للصورة}}'**
  String pricePerPhoto(num count);

  /// No description provided for @pricePlanFree.
  ///
  /// In ar, this message translates to:
  /// **'الخطة مجانية'**
  String get pricePlanFree;

  /// No description provided for @pricePerStep.
  ///
  /// In ar, this message translates to:
  /// **'السعر لكل خطوة'**
  String get pricePerStep;

  /// No description provided for @brandStartHere.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ هنا'**
  String get brandStartHere;

  /// The lowest price of a tool whose extras cost more. After «من» the dual is رصيدين.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{مجاناً} =1{من رصيد واحد} =2{من رصيدين} few{من {count} أرصدة} many{من {count} رصيداً} other{من {count} رصيد}}'**
  String priceFrom(num count);

  /// No description provided for @workFilm.
  ///
  /// In ar, this message translates to:
  /// **'فيلم'**
  String get workFilm;

  /// No description provided for @workDeck.
  ///
  /// In ar, this message translates to:
  /// **'عرض'**
  String get workDeck;

  /// No description provided for @workPost.
  ///
  /// In ar, this message translates to:
  /// **'منشور'**
  String get workPost;

  /// No description provided for @workShoot.
  ///
  /// In ar, this message translates to:
  /// **'صور'**
  String get workShoot;

  /// No description provided for @workPlan.
  ///
  /// In ar, this message translates to:
  /// **'خطة'**
  String get workPlan;

  /// No description provided for @workCatalog.
  ///
  /// In ar, this message translates to:
  /// **'مجلة'**
  String get workCatalog;

  /// No description provided for @workVideo.
  ///
  /// In ar, this message translates to:
  /// **'فيديو'**
  String get workVideo;

  /// No description provided for @workOther.
  ///
  /// In ar, this message translates to:
  /// **'عمل'**
  String get workOther;

  /// No description provided for @filterAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get filterAll;

  /// No description provided for @filterFilms.
  ///
  /// In ar, this message translates to:
  /// **'أفلام'**
  String get filterFilms;

  /// No description provided for @filterDecks.
  ///
  /// In ar, this message translates to:
  /// **'عروض'**
  String get filterDecks;

  /// No description provided for @filterPosts.
  ///
  /// In ar, this message translates to:
  /// **'منشورات'**
  String get filterPosts;

  /// No description provided for @filterShoots.
  ///
  /// In ar, this message translates to:
  /// **'صور'**
  String get filterShoots;

  /// No description provided for @filterPlans.
  ///
  /// In ar, this message translates to:
  /// **'خطط'**
  String get filterPlans;

  /// No description provided for @filterVideos.
  ///
  /// In ar, this message translates to:
  /// **'فيديو'**
  String get filterVideos;

  /// No description provided for @filterCatalogs.
  ///
  /// In ar, this message translates to:
  /// **'مجلات'**
  String get filterCatalogs;

  /// No description provided for @stateWorking.
  ///
  /// In ar, this message translates to:
  /// **'يُصنع'**
  String get stateWorking;

  /// No description provided for @stateWaiting.
  ///
  /// In ar, this message translates to:
  /// **'دورك'**
  String get stateWaiting;

  /// No description provided for @stateFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر'**
  String get stateFailed;

  /// No description provided for @inProgressWorking.
  ///
  /// In ar, this message translates to:
  /// **'يُصنع الآن، وسنُعلمك حين يجهز'**
  String get inProgressWorking;

  /// No description provided for @inProgressWaiting.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار مراجعتك لتكمل'**
  String get inProgressWaiting;

  /// No description provided for @today.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In ar, this message translates to:
  /// **'أمس'**
  String get yesterday;

  /// No description provided for @countSlides.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{شريحة واحدة} =2{شريحتان} few{{count} شرائح} many{{count} شريحة} other{{count} شريحة}}'**
  String countSlides(int count);

  /// No description provided for @countScenes.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{مشهد واحد} =2{مشهدان} few{{count} مشاهد} many{{count} مشهداً} other{{count} مشهد}}'**
  String countScenes(int count);

  /// No description provided for @countPosts.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{منشور واحد} =2{منشوران} few{{count} منشورات} many{{count} منشوراً} other{{count} منشور}}'**
  String countPosts(int count);

  /// No description provided for @countPhotos.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{صورة واحدة} =2{صورتان} few{{count} صور} many{{count} صورة} other{{count} صورة}}'**
  String countPhotos(int count);

  /// No description provided for @libraryEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لم تصنع شيئاً بعد'**
  String get libraryEmptyTitle;

  /// No description provided for @libraryEmptyBody.
  ///
  /// In ar, this message translates to:
  /// **'كل ما تصنعه يظهر هنا: العروض والمنشورات والصور والأفلام.'**
  String get libraryEmptyBody;

  /// No description provided for @libraryEmptyAction.
  ///
  /// In ar, this message translates to:
  /// **'اصنع أول عمل'**
  String get libraryEmptyAction;

  /// No description provided for @libraryEmptyFiltered.
  ///
  /// In ar, this message translates to:
  /// **'لا أعمال من هذا النوع بعد'**
  String get libraryEmptyFiltered;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
