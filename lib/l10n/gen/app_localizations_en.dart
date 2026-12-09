// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Rushd Studio';

  @override
  String get retry => 'Try again';

  @override
  String get errorNetwork =>
      'Couldn\'t connect. Check your internet and try again.';

  @override
  String get errorUnknown => 'Something unexpected happened. Please try again.';

  @override
  String get errorServer =>
      'Something went wrong on our side. Try again shortly.';

  @override
  String errorServerWithRef(String ref) {
    return 'Something went wrong on our side. Try again shortly. Error code: $ref';
  }

  @override
  String get errorSessionEnded => 'Your session ended. Please sign in again.';

  @override
  String get errorInvalidCredentials => 'The email or password is incorrect.';

  @override
  String get errorSocialSignInFailed =>
      'Couldn\'t sign you in. Please try again.';

  @override
  String get errorSignInMethodUnavailable =>
      'This sign-in method isn\'t available right now.';

  @override
  String get errorAppleEmailMissing =>
      'Apple didn\'t share your email. Remove the app from the sign-in list in your Apple ID, then try again.';

  @override
  String errorInsufficientCredits(String needed, String balance) {
    return 'Not enough credits for this step: it needs $needed, and you have $balance.';
  }

  @override
  String get errorInsufficientCreditsGeneric =>
      'Not enough credits for this step.';

  @override
  String get errorEmailNotVerified =>
      'Activate your account first with the link in the welcome email we sent you.';

  @override
  String get errorAccountDisabled =>
      'This account is disabled. Please contact support.';

  @override
  String get errorAccountPendingDeletion =>
      'This account is being deleted. Sign in again if you want to keep it.';

  @override
  String get errorReauthenticationRequired =>
      'To continue, confirm it\'s you with your password or by signing in again.';

  @override
  String get errorPurchaseOtherAccount =>
      'This purchase belongs to another Rushd account. Sign in with the account that bought it.';

  @override
  String get errorPurchaseInvalid =>
      'We couldn\'t verify this purchase. We\'ll try again later.';

  @override
  String get errorStoreDisabled =>
      'In-app purchases aren\'t available right now.';

  @override
  String get errorForbidden => 'You don\'t have permission to do this.';

  @override
  String get errorNotFound => 'This item no longer exists.';

  @override
  String get errorAlreadyExists => 'This already exists.';

  @override
  String get errorBusy =>
      'A step is already running on this item. Wait for it to finish, then try again.';

  @override
  String get errorConflict => 'This item has changed. Refresh and try again.';

  @override
  String get errorTooLarge => 'The file is larger than allowed.';

  @override
  String get errorValidation => 'Please check the highlighted fields.';

  @override
  String get errorUpgradeRequired =>
      'A newer version of the app is available. Update to continue.';

  @override
  String get errorRateLimited =>
      'Too many requests in a short time. Wait a moment, then try again.';

  @override
  String get errorDailyLimit =>
      'You\'ve used today\'s allowance. Try again tomorrow.';

  @override
  String get errorLimitReached => 'You\'ve reached the limit for this item.';

  @override
  String get errorBadRequest =>
      'Couldn\'t complete the request. Check the details and try again.';

  @override
  String get errorUpstream =>
      'An outside service isn\'t responding. Try again shortly.';

  @override
  String get welcomeTitle => 'Your brand\'s studio, in your pocket';

  @override
  String get welcomeIntro =>
      'Pick what you need, answer a few questions, and get content ready in your brand.';

  @override
  String get welcomeStart => 'Start for free';

  @override
  String get welcomeHaveAccount => 'I have an account · Sign in';

  @override
  String get welcomeMoreTools => 'Also: Video Studio and product catalogs';

  @override
  String get toolDeck => 'Presentations';

  @override
  String get toolPost => 'Posts';

  @override
  String get toolShoot => 'Product photos';

  @override
  String get toolFilm => 'Brand film';

  @override
  String get toolPlan => 'Marketing plan';

  @override
  String get updateTitle => 'Update the app';

  @override
  String get updateBody =>
      'A newer version of Rushd Studio is available, and this one is no longer supported. Update from the store to continue.';

  @override
  String get signInTitle => 'Sign in';

  @override
  String get signInSubtitle => 'Welcome back to Rushd Studio.';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get forgotPasswordLink => 'Forgot your password?';

  @override
  String get signInButton => 'Sign in';

  @override
  String get noAccountPrompt => 'Don\'t have an account?';

  @override
  String get createAccountLink => 'Create one';

  @override
  String get signUpTitle => 'Create your account';

  @override
  String signUpSubtitle(String credits) {
    return 'Your account starts with $credits welcome credits.';
  }

  @override
  String get nameLabel => 'Name';

  @override
  String get phoneLabel => 'Mobile number';

  @override
  String get companyLabel => 'Business name';

  @override
  String get optional => '(optional)';

  @override
  String get signUpButton => 'Create my account';

  @override
  String get haveAccountPrompt => 'Have an account?';

  @override
  String get signInLink => 'Sign in';

  @override
  String get emailAlreadyRegistered =>
      'An account with this email already exists. Sign in, or reset your password if you forgot it.';

  @override
  String get checkInboxTitle => 'Check your inbox';

  @override
  String checkInboxBody(String email) {
    return 'We sent an activation link to $email. Open it, then sign in.';
  }

  @override
  String get forgotTitle => 'Reset your password';

  @override
  String get forgotSubtitle =>
      'Enter your email and we\'ll send you a link to set a new password.';

  @override
  String get forgotButton => 'Send the link';

  @override
  String get forgotSent =>
      'If an account uses this email, a message with the link will arrive within minutes. The link works for one hour.';

  @override
  String get validationEmail => 'Enter a valid email address.';

  @override
  String get validationPasswordRequired => 'Enter your password.';

  @override
  String get validationPasswordShort =>
      'The password needs at least 8 characters.';

  @override
  String get validationPhone =>
      'Enter 8 to 15 digits, optionally starting with +.';

  @override
  String get accountKept =>
      'We cancelled your account\'s deletion. Your account stays as it is.';

  @override
  String get signOut => 'Sign out';

  @override
  String get greetingMorning => 'Good morning';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String get creditsLabel => 'credits';

  @override
  String creditsBalance(String credits) {
    return 'Your balance: $credits credits';
  }

  @override
  String get todayPostReady => 'Today\'s post from your plan · Ready';

  @override
  String get todayPostPending =>
      'Today\'s post from your plan · Not designed yet';

  @override
  String get todayPostPublish => 'Publish';

  @override
  String get todayPostDesign => 'Design it';

  @override
  String get noBrandCaption => 'Start here';

  @override
  String get noBrandTitle => 'Set up your brand once';

  @override
  String get noBrandAction => 'Start';

  @override
  String get homeWhatToMake => 'What do you want to make?';

  @override
  String get homeAllTools => 'All tools explained';

  @override
  String get toolDeckTitle => 'Presentations';

  @override
  String get toolDeckPromise =>
      'Describe your topic or upload a file, and get a full deck';

  @override
  String get toolPostTitle => 'Social post';

  @override
  String get toolPostPromise => 'From an idea to a post with picture and text';

  @override
  String get toolShootTitle => 'Product Studio';

  @override
  String get toolShootPromise => 'Ad photos from a single photo';

  @override
  String get toolVideoTitle => 'Video Studio';

  @override
  String get toolVideoPromise =>
      'Editing, subtitles and graphics for your video';

  @override
  String get toolFilmTitle => 'Brand film';

  @override
  String get toolFilmPromise => 'A narrated promo film from your idea';

  @override
  String get toolPlanTitle => 'Marketing plan';

  @override
  String get toolPlanPromise => 'A full month of content';

  @override
  String get toolCatalogTitle => 'Catalog';

  @override
  String get toolCatalogPromise =>
      'A product catalog with a share link and a printable file';

  @override
  String get toolBrandTitle => 'My brand';

  @override
  String get toolBrandPromise =>
      'Your logo, colors and fonts in everything you make';

  @override
  String get tabHome => 'Home';

  @override
  String get tabLibrary => 'My work';

  @override
  String get tabCreate => 'Create';

  @override
  String get tabCreateHint => 'Create new content';

  @override
  String get tabPlan => 'Plan';

  @override
  String get tabAccount => 'Account';

  @override
  String get navigationLabel => 'Main navigation';

  @override
  String get comingSoon => 'Coming soon to the app.';

  @override
  String get createSubtitle => 'Pick a tool and we\'ll guide you step by step';

  @override
  String get close => 'Close';

  @override
  String get createGroupSocial => 'For social media';

  @override
  String get createGroupSell => 'To present and sell';

  @override
  String get createGroupVideo => 'For video';

  @override
  String get createGroupBrand => 'Your brand';

  @override
  String get createPostSummary => 'A picture and text, ready from your idea';

  @override
  String get createPlanSummary => 'A full month of content';

  @override
  String get createDeckSummary => 'A full deck from a topic or a file';

  @override
  String get createShootSummary => 'Ad photos from a single photo';

  @override
  String get createCatalogSummary => 'Your products and prices in a catalog';

  @override
  String get createFilmSummary => 'From your idea or file, with a director';

  @override
  String get createVideoSummary => 'Editing and subtitles for your video';

  @override
  String get createBrandSummary => 'Your logo, colors and fonts';

  @override
  String priceCredits(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count credits',
      one: '1 credit',
      zero: 'Free',
    );
    return '$_temp0';
  }

  @override
  String pricePerSlide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count credits a slide',
      one: '1 credit a slide',
      zero: 'Free slides',
    );
    return '$_temp0';
  }

  @override
  String pricePerPhoto(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count credits a photo',
      one: '1 credit a photo',
      zero: 'Free photos',
    );
    return '$_temp0';
  }

  @override
  String get pricePlanFree => 'The plan is free';

  @override
  String get pricePerStep => 'Priced per step';

  @override
  String get brandStartHere => 'Start here';

  @override
  String priceFrom(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'From $count credits',
      one: 'From 1 credit',
      zero: 'Free',
    );
    return '$_temp0';
  }

  @override
  String get workFilm => 'Film';

  @override
  String get workDeck => 'Deck';

  @override
  String get workPost => 'Post';

  @override
  String get workShoot => 'Photos';

  @override
  String get workPlan => 'Plan';

  @override
  String get workCatalog => 'Catalog';

  @override
  String get workVideo => 'Video';

  @override
  String get workOther => 'Work';

  @override
  String get filterAll => 'All';

  @override
  String get filterFilms => 'Films';

  @override
  String get filterDecks => 'Decks';

  @override
  String get filterPosts => 'Posts';

  @override
  String get filterShoots => 'Photos';

  @override
  String get filterPlans => 'Plans';

  @override
  String get filterVideos => 'Videos';

  @override
  String get filterCatalogs => 'Catalogs';

  @override
  String get stateWorking => 'Making';

  @override
  String get stateWaiting => 'Your turn';

  @override
  String get stateFailed => 'Failed';

  @override
  String get inProgressWorking =>
      'Being made now; we\'ll let you know when it\'s ready';

  @override
  String get inProgressWaiting => 'Waiting for your review to continue';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String countSlides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count slides',
      one: '1 slide',
    );
    return '$_temp0';
  }

  @override
  String countScenes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scenes',
      one: '1 scene',
    );
    return '$_temp0';
  }

  @override
  String countPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posts',
      one: '1 post',
    );
    return '$_temp0';
  }

  @override
  String countPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos',
      one: '1 photo',
    );
    return '$_temp0';
  }

  @override
  String get libraryEmptyTitle => 'You haven\'t made anything yet';

  @override
  String get libraryEmptyBody =>
      'Everything you make shows up here: decks, posts, photos and films.';

  @override
  String get libraryEmptyAction => 'Make your first one';

  @override
  String get libraryEmptyFiltered => 'Nothing of this kind yet';
}
