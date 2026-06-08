import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_sr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('en'),
    Locale('es'),
    Locale('sr'),
  ];

  /// The conventional newborn programmer greeting
  ///
  /// In en, this message translates to:
  /// **'Hello World!'**
  String get helloWorld;

  /// App bar title and main button text for the login screen
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @signInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get signInToContinue;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @enterEmailHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email here'**
  String get enterEmailHint;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @enterPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password here'**
  String get enterPasswordHint;

  /// No description provided for @notRegisteredYet.
  ///
  /// In en, this message translates to:
  /// **'Not registered yet? Register here'**
  String get notRegisteredYet;

  /// No description provided for @errorUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'User not found'**
  String get errorUserNotFound;

  /// No description provided for @errorWrongCredentials.
  ///
  /// In en, this message translates to:
  /// **'Wrong credentials!'**
  String get errorWrongCredentials;

  /// No description provided for @errorAuthError.
  ///
  /// In en, this message translates to:
  /// **'Authentication error'**
  String get errorAuthError;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @createAccountToGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Create an account to get started'**
  String get createAccountToGetStarted;

  /// No description provided for @alreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'Already registered? Login here'**
  String get alreadyRegistered;

  /// No description provided for @errorWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'Weak Password'**
  String get errorWeakPassword;

  /// No description provided for @errorEmailAlreadyInUse.
  ///
  /// In en, this message translates to:
  /// **'Email already in use'**
  String get errorEmailAlreadyInUse;

  /// No description provided for @errorInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'This is an invalid email'**
  String get errorInvalidEmail;

  /// No description provided for @errorFailedToRegister.
  ///
  /// In en, this message translates to:
  /// **'Failed to Register'**
  String get errorFailedToRegister;

  /// No description provided for @verifyEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify email'**
  String get verifyEmailTitle;

  /// No description provided for @verifyYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get verifyYourEmail;

  /// No description provided for @verificationEmailSent.
  ///
  /// In en, this message translates to:
  /// **'We\'ve sent you a verification email. Please check your inbox.'**
  String get verificationEmailSent;

  /// No description provided for @checkSpamFolderInstruction.
  ///
  /// In en, this message translates to:
  /// **'If you don\'t see it, check your spam/junk folder and the Promotions tab.'**
  String get checkSpamFolderInstruction;

  /// No description provided for @resendVerification.
  ///
  /// In en, this message translates to:
  /// **'Resend verification'**
  String get resendVerification;

  /// No description provided for @restart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get restart;

  /// No description provided for @mainMenuTitle.
  ///
  /// In en, this message translates to:
  /// **'Main menu'**
  String get mainMenuTitle;

  /// No description provided for @signOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOutTitle;

  /// No description provided for @logoutConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get logoutConfirmation;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @newGame.
  ///
  /// In en, this message translates to:
  /// **'New Game'**
  String get newGame;

  /// No description provided for @loadGame.
  ///
  /// In en, this message translates to:
  /// **'Load Game'**
  String get loadGame;

  /// No description provided for @selectCampaignLocked.
  ///
  /// In en, this message translates to:
  /// **'Select Campaign (Locked)'**
  String get selectCampaignLocked;

  /// No description provided for @chapterSelectLocked.
  ///
  /// In en, this message translates to:
  /// **'Chapter Select (Locked)'**
  String get chapterSelectLocked;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @createNewGameTitle.
  ///
  /// In en, this message translates to:
  /// **'Create New Game - Choose a slot (up to 5)'**
  String get createNewGameTitle;

  /// No description provided for @loadGameTitle.
  ///
  /// In en, this message translates to:
  /// **'Load Game - Select a save slot (up to 10)'**
  String get loadGameTitle;

  /// No description provided for @newSlot.
  ///
  /// In en, this message translates to:
  /// **'New Slot'**
  String get newSlot;

  /// No description provided for @saveSlot.
  ///
  /// In en, this message translates to:
  /// **'Save Slot'**
  String get saveSlot;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @load.
  ///
  /// In en, this message translates to:
  /// **'Load'**
  String get load;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @todoSlotPreview.
  ///
  /// In en, this message translates to:
  /// **'TODO: show slot preview / metadata'**
  String get todoSlotPreview;

  /// No description provided for @todoSaveTimestamp.
  ///
  /// In en, this message translates to:
  /// **'TODO: show save timestamp / progress'**
  String get todoSaveTimestamp;

  /// No description provided for @todoLanguageSelection.
  ///
  /// In en, this message translates to:
  /// **'TODO: add language selection (e.g., English / Serbian)'**
  String get todoLanguageSelection;

  /// No description provided for @introSceneTitle.
  ///
  /// In en, this message translates to:
  /// **'Prologue'**
  String get introSceneTitle;

  /// No description provided for @introSceneBody.
  ///
  /// In en, this message translates to:
  /// **'There are places that refuse for a long time to admit that something has changed.\nMorning comes. Smoke rises. The bell calls.\nAnd the world, for a moment, looks as if it ought to be trusted.\nThen the small things appear.\nA cough that lasts longer than it should.\nDoors that close a little earlier.\nA mother who does not let her child outside, but does not say why.\nA man who crosses himself twice instead of once.\nNo one speaks the truth.\nNot because they do not know it.\nBut because, spoken aloud, it would become real.\nSo they wait.\nThey wait for it to pass.\nThey wait for someone else to admit it first.\nBut some mornings fix nothing.\nThey only bring more silence.\n\nSomewhere beneath the church, a man opens his eyes.\nHe does not know where he is.\nHe does not know his name.\nHe does not know who left him there, or why he is the only one still alive.\nHe only feels the cold beneath his cheek.\nThe smell of something kept shut away for too long.\nAnd blood under his fingernails that may not be his.\nSomeone locked the door.\nSomeone had a reason.'**
  String get introSceneBody;

  /// No description provided for @introSceneContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get introSceneContinue;

  /// No description provided for @sceneOneTitle.
  ///
  /// In en, this message translates to:
  /// **'Scene 1 - Awakening in the lower room'**
  String get sceneOneTitle;

  /// No description provided for @sceneOneBody.
  ///
  /// In en, this message translates to:
  /// **'You wake on stone.\nAt first you think your face is in water. But it is not water. The stone is only cold and wet - from damp, breath, something you do not want to understand.\nYou try to move. Your body barely obeys.\nYou do not know who you are.\nYou do not know where you are.\nYou do not know how you got here.'**
  String get sceneOneBody;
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
      <String>['en', 'es', 'sr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'sr':
      return AppLocalizationsSr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
