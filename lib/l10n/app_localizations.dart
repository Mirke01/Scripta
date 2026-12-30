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

  /// No description provided for @helloWorld.
  ///
  /// In en, this message translates to:
  /// **'Hello World!'**
  String get helloWorld;

  /// No description provided for @login.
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

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @quickGoogleSignIn.
  ///
  /// In en, this message translates to:
  /// **'Quick sign-in with Google'**
  String get quickGoogleSignIn;

  /// No description provided for @orViaEmail.
  ///
  /// In en, this message translates to:
  /// **'— or via email —'**
  String get orViaEmail;

  /// No description provided for @authEpigraph.
  ///
  /// In en, this message translates to:
  /// **'\"Every choice leaves its mark in stone or blood.\"'**
  String get authEpigraph;

  /// No description provided for @sessionKeptHint.
  ///
  /// In en, this message translates to:
  /// **'Session stays signed in'**
  String get sessionKeptHint;

  /// No description provided for @passwordStrengthLabel.
  ///
  /// In en, this message translates to:
  /// **'Seal strength'**
  String get passwordStrengthLabel;

  /// No description provided for @passwordStrengthWeak.
  ///
  /// In en, this message translates to:
  /// **'Spark'**
  String get passwordStrengthWeak;

  /// No description provided for @passwordStrengthMedium.
  ///
  /// In en, this message translates to:
  /// **'Flame'**
  String get passwordStrengthMedium;

  /// No description provided for @passwordStrengthStrong.
  ///
  /// In en, this message translates to:
  /// **'Forgefire'**
  String get passwordStrengthStrong;

  /// No description provided for @orContinueWith.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get orContinueWith;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password'**
  String get confirmPasswordHint;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @resetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPasswordTitle;

  /// No description provided for @resetPasswordDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address and we will send you a password reset link.'**
  String get resetPasswordDescription;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send Link'**
  String get sendResetLink;

  /// No description provided for @passwordResetSent.
  ///
  /// In en, this message translates to:
  /// **'A password reset link has been sent to your email.'**
  String get passwordResetSent;

  /// No description provided for @errorEmptyEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email address.'**
  String get errorEmptyEmail;

  /// No description provided for @errorEmptyPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password.'**
  String get errorEmptyPassword;

  /// No description provided for @errorPasswordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get errorPasswordsDoNotMatch;

  /// No description provided for @errorTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many failed attempts. Please try again in a few minutes.'**
  String get errorTooManyRequests;

  /// No description provided for @errorNetworkFailed.
  ///
  /// In en, this message translates to:
  /// **'Network error. Please check your connection and try again.'**
  String get errorNetworkFailed;

  /// No description provided for @errorAccountExistsDifferentCredential.
  ///
  /// In en, this message translates to:
  /// **'An account already exists with this email using a different sign-in method.'**
  String get errorAccountExistsDifferentCredential;

  /// No description provided for @errorDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Notice'**
  String get errorDialogTitle;

  /// No description provided for @okButton.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get okButton;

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

  /// No description provided for @chapterSelect.
  ///
  /// In en, this message translates to:
  /// **'Chapter Select'**
  String get chapterSelect;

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
  /// **'Load Game - Select a save slot (up to 5)'**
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

  /// No description provided for @emptySlot.
  ///
  /// In en, this message translates to:
  /// **'Empty slot'**
  String get emptySlot;

  /// No description provided for @allocatedSlot.
  ///
  /// In en, this message translates to:
  /// **'Allocated'**
  String get allocatedSlot;

  /// No description provided for @deleteSlot.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteSlot;

  /// No description provided for @deleteSlotConfirmationTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete game slot?'**
  String get deleteSlotConfirmationTitle;

  /// No description provided for @deleteSlotConfirmationMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this slot? This will remove its autosave and all manual saves.'**
  String get deleteSlotConfirmationMessage;

  /// No description provided for @deleteSaveConfirmationTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete save game?'**
  String get deleteSaveConfirmationTitle;

  /// No description provided for @deleteSaveConfirmationMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this saved game? This only removes this manual save slot.'**
  String get deleteSaveConfirmationMessage;

  /// No description provided for @startOrLoadGameSlotFirst.
  ///
  /// In en, this message translates to:
  /// **'Start or load a game slot first.'**
  String get startOrLoadGameSlotFirst;

  /// No description provided for @saveGameButton.
  ///
  /// In en, this message translates to:
  /// **'Save Game'**
  String get saveGameButton;

  /// No description provided for @saveGameSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Game saved successfully!'**
  String get saveGameSuccessMessage;

  /// No description provided for @previousChoicesButton.
  ///
  /// In en, this message translates to:
  /// **'See previous choices'**
  String get previousChoicesButton;

  /// No description provided for @previousChoicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Previous choices'**
  String get previousChoicesTitle;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @changeLanguageOption.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguageOption;

  /// No description provided for @quitGameOption.
  ///
  /// In en, this message translates to:
  /// **'Quit'**
  String get quitGameOption;

  /// No description provided for @gameOverTitle.
  ///
  /// In en, this message translates to:
  /// **'Game Over'**
  String get gameOverTitle;

  /// No description provided for @gameOverClosingText1.
  ///
  /// In en, this message translates to:
  /// **'The dark takes the rest. Your story ends here - unless you choose where to begin again.'**
  String get gameOverClosingText1;

  /// No description provided for @gameOverClosingText2.
  ///
  /// In en, this message translates to:
  /// **'The road does not mourn you. By dawn, rain has thinned your blood in the dust, and the world has already found another silence to keep.'**
  String get gameOverClosingText2;

  /// No description provided for @gameOverClosingText3.
  ///
  /// In en, this message translates to:
  /// **'No song carries your name beyond this place. Those who might have remembered you will only remember that someone never arrived.'**
  String get gameOverClosingText3;

  /// No description provided for @gameOverClosingText4.
  ///
  /// In en, this message translates to:
  /// **'Somewhere beyond the dark, the quiet voice continues without you. It has lost a hand, perhaps, but not its purpose.'**
  String get gameOverClosingText4;

  /// No description provided for @reloadLastSave.
  ///
  /// In en, this message translates to:
  /// **'Reload last save'**
  String get reloadLastSave;

  /// No description provided for @startOver.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get startOver;

  /// No description provided for @gameOverNoSaveAvailable.
  ///
  /// In en, this message translates to:
  /// **'No saved game is available.'**
  String get gameOverNoSaveAvailable;

  /// No description provided for @introSceneTitle.
  ///
  /// In en, this message translates to:
  /// **'Prologue'**
  String get introSceneTitle;

  /// No description provided for @introSceneBody.
  ///
  /// In en, this message translates to:
  /// **'There are places that refuse for a long time to admit that something has changed.\nMorning comes. Smoke rises. The bell calls.\nAnd the world, for a moment, looks as if it ought to be trusted.\nThen the small things appear.\nA cough that lasts longer than it should.\nDoors that close a little earlier.\nA mother who does not let her child outside, but does not say why.\nA man who crosses himself twice instead of once.\nNo one speaks the truth.\nNot because they do not know it.\nBut because, spoken aloud, it would become real.\nSo they wait.\nThey wait for it to pass.\nThey wait for someone else to admit it first.\nBut some mornings fix nothing.\nThey only bring more silence.\n\nSomewhere beneath the church, a man opens his eyes.\nHe does not know where he is.\nHe does not know his name.\nHe does not know who left him there, or why someone locked him below.\nHe only feels the cold beneath his cheek.\nThe smell of something kept shut away for too long.\nAnd blood under his fingernails that may not be his.\nSomeone locked the door.\nSomeone had a reason.'**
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
  /// **'You wake on stone.\nAt first you think your face is in water. But it is not water. The stone is only cold and wet - from damp, breath, something you do not want to understand.\nYou try to move. Your body barely obeys.\nNo name comes to you.\nNo place answers when you search your memory.\nOnly one question remains: how did you get here?'**
  String get sceneOneBody;

  /// No description provided for @sceneOneChoiceLookAtSelf.
  ///
  /// In en, this message translates to:
  /// **'Look at yourself'**
  String get sceneOneChoiceLookAtSelf;

  /// No description provided for @sceneOneChoiceSearchRoom.
  ///
  /// In en, this message translates to:
  /// **'Search the room'**
  String get sceneOneChoiceSearchRoom;

  /// No description provided for @sceneOneChoiceInspectWallCorpse.
  ///
  /// In en, this message translates to:
  /// **'Inspect the corpse by the wall'**
  String get sceneOneChoiceInspectWallCorpse;

  /// No description provided for @sceneOneChoiceInspectDoorCorpse.
  ///
  /// In en, this message translates to:
  /// **'Inspect the corpse by the door'**
  String get sceneOneChoiceInspectDoorCorpse;

  /// No description provided for @sceneOneChoiceForceDoor.
  ///
  /// In en, this message translates to:
  /// **'Try to force the door'**
  String get sceneOneChoiceForceDoor;

  /// No description provided for @sceneOneChoicePickLock.
  ///
  /// In en, this message translates to:
  /// **'Try to pick the lock'**
  String get sceneOneChoicePickLock;

  /// No description provided for @sceneOneChoiceUnlockDoor.
  ///
  /// In en, this message translates to:
  /// **'Try to unlock the door'**
  String get sceneOneChoiceUnlockDoor;

  /// No description provided for @sceneOneChoiceExitRoom.
  ///
  /// In en, this message translates to:
  /// **'Go outside'**
  String get sceneOneChoiceExitRoom;

  /// No description provided for @sceneOneChoiceCallForHelp.
  ///
  /// In en, this message translates to:
  /// **'Call for help'**
  String get sceneOneChoiceCallForHelp;

  /// No description provided for @sceneOneChoiceInspectThirdCorpse.
  ///
  /// In en, this message translates to:
  /// **'Inspect the corpse under the table'**
  String get sceneOneChoiceInspectThirdCorpse;

  /// No description provided for @sceneOneLookAtSelfOutput.
  ///
  /// In en, this message translates to:
  /// **'You lower your gaze.\nYou are wearing a coarse peasant shirt. The sleeves are too short. The cloth scratches at your neck – as if it is not yours. On your left wrist you see a paler mark around the skin. Thin, even. As if something had rested there for a long time and is now missing. There is blood under your fingernails. You do not know if it is yours.\nThen you feel a dull, smoldering pain in your side. When you lift the hem of that borrowed shirt, you find a cut. It is not deep, your guts are safe, but it bleeds slowly and stubbornly. You try to make a quick jerk to the side, just to test your reflexes, but sharp pain cuts through you at once and forces you to hunch over.'**
  String get sceneOneLookAtSelfOutput;

  /// No description provided for @sceneOneSearchRoomFirstOutput.
  ///
  /// In en, this message translates to:
  /// **'Your sight slowly clears.\nNot enough for the world to become normal. Only enough for it to stop falling apart. Walls gain edges. The floor becomes floor. The door becomes door.\nWith clarity comes something worse.\nAgainst the cold wall lies a body. Motionless. Twisted at a strange angle, as if someone had simply thrown it there. Another sits by the door, head sunk onto its chest.\nTwo bodies. Two dead.\nThey do not look familiar. Your own name is still missing. Worst of all - you cannot understand why you are the one still breathing.'**
  String get sceneOneSearchRoomFirstOutput;

  /// No description provided for @sceneOneSearchRoomRepeatOutput.
  ///
  /// In en, this message translates to:
  /// **'You try to look more carefully.\nIt sounds easier than it is. Every time you move your gaze, the room follows it for a moment.\nYou see nothing new. Or you do not yet know how to look properly.'**
  String get sceneOneSearchRoomRepeatOutput;

  /// No description provided for @sceneOneSearchRoomPotionOutput.
  ///
  /// In en, this message translates to:
  /// **'Now you see better.\nAnd because of that, you notice something you missed before. Under the table, barely visible in this shadow, lying down -\nA third body.'**
  String get sceneOneSearchRoomPotionOutput;

  /// No description provided for @sceneOneForceDoorFirstOutput.
  ///
  /// In en, this message translates to:
  /// **'You approach the door. The wood is thick, damp, reinforced with iron bands.\nYou pull once. It does not move. You pull harder. Something clouds in your stomach and you have to lean your whole body against it until it passes.\nIt is locked. From the other side.'**
  String get sceneOneForceDoorFirstOutput;

  /// No description provided for @sceneOneForceDoorSecondOutput.
  ///
  /// In en, this message translates to:
  /// **'You strike it with your shoulder. Pain spills down your arm, dull and deep. White dots flare before your eyes. You have to grab the iron band to keep from falling.\nThe door is not only stronger than you. Right now, it is stronger than the body you have.\n\nSomeone did not want you to get out.'**
  String get sceneOneForceDoorSecondOutput;

  /// No description provided for @sceneOneForceDoorRepeatOutput.
  ///
  /// In en, this message translates to:
  /// **'You know you cannot do it. You try because you have no better idea. Your shoulder would be grateful if you stopped.'**
  String get sceneOneForceDoorRepeatOutput;

  /// No description provided for @sceneOneForceDoorExhaustedOutput.
  ///
  /// In en, this message translates to:
  /// **'You set your shoulder toward the door again, but your body refuses before the blow begins.\nThere is no strength left for this. Not like this. Not until something changes.'**
  String get sceneOneForceDoorExhaustedOutput;

  /// No description provided for @sceneOneForceDoorSuccessOutput.
  ///
  /// In en, this message translates to:
  /// **'You set your shoulder against the door.\nThis time the world does not flee from you. Your legs are still weak, but they obey. Your hands tremble, but they do not give up.\nYou strike once. The wood groans. The second time you aim lower, where damp has eaten the edge. You do not know why there. You only see that it is weaker. The third blow breaks something in the frame. Not the lock. The wood around it.\nCold air enters through the crack.\nThe door opens enough for you to slip through.'**
  String get sceneOneForceDoorSuccessOutput;

  /// No description provided for @sceneOnePickLockOutput.
  ///
  /// In en, this message translates to:
  /// **'You push the wire into the lock.\nThe first motion does nothing. The second catches. The third nearly snaps the wire.\nThen you stop trying by force. You only listen. Metal scrapes metal. Somewhere inside, a small tooth refuses to move.\nYour fingers steady. Your breathing slows.\nThat frightens you. A man who woke among the dead should not pick a lock this calmly.\nYou press once more.\nClick.\nThe lock gives. At the same instant, the crude lockpick snaps inside it. You pull out only a useless half, but the door is unlocked.'**
  String get sceneOnePickLockOutput;

  /// No description provided for @sceneOneUnlockDoorOutput.
  ///
  /// In en, this message translates to:
  /// **'The key is cold and smaller than you expected.\nIt does not look like a key for a heavy door. More like a key for something that does not want to be noticed.\nYou put it in the lock. It enters without resistance. You turn it once - then a little more, deeper than an ordinary lock should allow.\nBehind the wood, something heavy shifts. Not only the latch. Some inner barrier.\nThe door unlocks.'**
  String get sceneOneUnlockDoorOutput;

  /// No description provided for @sceneOneCallForHelpFirstOutput.
  ///
  /// In en, this message translates to:
  /// **'You try to shout.\nOnly a rough sound comes out of your throat, dry and unrecognizable. As if it is not yours.\nThe second attempt is stronger. \"Heeey!\"\nNo one answers.'**
  String get sceneOneCallForHelpFirstOutput;

  /// No description provided for @sceneOneCallForHelpRepeatOutput.
  ///
  /// In en, this message translates to:
  /// **'You stop. You think you heard something. Outside. Or maybe you did not. In this kind of silence, it is hard to know the difference.'**
  String get sceneOneCallForHelpRepeatOutput;

  /// No description provided for @sceneOneWallCorpsePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'You kneel beside the body by the wall.\nThis leads to scene 2.'**
  String get sceneOneWallCorpsePlaceholder;

  /// No description provided for @sceneOneDoorCorpsePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'You approach the body by the door.\nThis leads to scene 3.'**
  String get sceneOneDoorCorpsePlaceholder;

  /// No description provided for @sceneOneThirdCorpsePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'You crouch beside the body under the table.\nThis leads to scene 4.'**
  String get sceneOneThirdCorpsePlaceholder;

  /// No description provided for @sceneOneExitPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'You squeeze through the opening.\nThis leads to scene 5.'**
  String get sceneOneExitPlaceholder;

  /// No description provided for @sceneTwoTitle.
  ///
  /// In en, this message translates to:
  /// **'Scene 2 - The corpse by the wall'**
  String get sceneTwoTitle;

  /// No description provided for @sceneTwoBody.
  ///
  /// In en, this message translates to:
  /// **'The man by the wall died young.\nOr the sickness was merciful enough to leave him his face.\nHe lies on his side, one hand beneath his coat, the other across his stomach. As if he is guarding something even death failed to take from him. Dry foam clings to his lips. There is no ring on his finger. But the skin in one place says there used to be.'**
  String get sceneTwoBody;

  /// No description provided for @sceneTwoChoiceSearchCoat.
  ///
  /// In en, this message translates to:
  /// **'Search the coat'**
  String get sceneTwoChoiceSearchCoat;

  /// No description provided for @sceneTwoChoiceReadLetter.
  ///
  /// In en, this message translates to:
  /// **'Read the letter'**
  String get sceneTwoChoiceReadLetter;

  /// No description provided for @sceneTwoChoiceSearchBoots.
  ///
  /// In en, this message translates to:
  /// **'Search the boots'**
  String get sceneTwoChoiceSearchBoots;

  /// No description provided for @sceneTwoChoiceTakeKnife.
  ///
  /// In en, this message translates to:
  /// **'Take the knife'**
  String get sceneTwoChoiceTakeKnife;

  /// No description provided for @sceneTwoChoiceSearchCorpseCarefully.
  ///
  /// In en, this message translates to:
  /// **'Search the corpse more carefully'**
  String get sceneTwoChoiceSearchCorpseCarefully;

  /// No description provided for @sceneTwoChoiceInspectDoorCorpse.
  ///
  /// In en, this message translates to:
  /// **'Inspect the corpse by the door'**
  String get sceneTwoChoiceInspectDoorCorpse;

  /// No description provided for @sceneTwoChoiceLeaveBody.
  ///
  /// In en, this message translates to:
  /// **'Leave the body'**
  String get sceneTwoChoiceLeaveBody;

  /// No description provided for @sceneTwoSearchCoatOutput.
  ///
  /// In en, this message translates to:
  /// **'You slide your hand beneath the coat. The fabric is cold and stiff with dried damp.\nYour fingers find a folded paper.\nA letter. Opened many times.'**
  String get sceneTwoSearchCoatOutput;

  /// No description provided for @sceneTwoReadLetterOutput.
  ///
  /// In en, this message translates to:
  /// **'The letter says:\n\nDo not wait for me by the square. My husband locked the back door, and old Portforio watches through the window even when he sleeps.\nIf you are still alive when this passes, go to the dry creek. Where the stone splits, keep to the right until the old mill. Beyond it, the road bends toward the Valley.\nDo not come if you cough.\nDo not come if you stood in the line.'**
  String get sceneTwoReadLetterOutput;

  /// No description provided for @sceneTwoSearchBootsOutput.
  ///
  /// In en, this message translates to:
  /// **'One of his boots is loose.\nWhen you pull it free, a short knife falls out. It is not military. It is not a kitchen knife either. It is too well hidden to be accidental.'**
  String get sceneTwoSearchBootsOutput;

  /// No description provided for @sceneTwoTakeKnifeOutput.
  ///
  /// In en, this message translates to:
  /// **'You put it away. It is cold and lighter than it looks.'**
  String get sceneTwoTakeKnifeOutput;

  /// No description provided for @sceneTwoSearchCorpseCarefullyOutput.
  ///
  /// In en, this message translates to:
  /// **'You have to turn him over.\nThat sounds simple until you try. When you move him, the smell that rises from his clothes nearly knocks you down. You wait for it to pass, then continue.\nSomething slips from beneath his neck.\nYou pick it up from the stone. Half of a thin ring, broken through the middle. As if someone snapped off exactly one half and left with it. On the inner side, only one letter is carved.\nM.\nYou do not know whose it is. You do not know why it is here.\nBut as you hold it, you feel that it matters.'**
  String get sceneTwoSearchCorpseCarefullyOutput;

  /// No description provided for @sceneTwoDoorCorpsePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'You approach the corpse by the door.\nThis leads to scene 3.'**
  String get sceneTwoDoorCorpsePlaceholder;

  /// No description provided for @sceneThreeTitle.
  ///
  /// In en, this message translates to:
  /// **'Scene 3 - The corpse by the door'**
  String get sceneThreeTitle;

  /// No description provided for @sceneThreeBody.
  ///
  /// In en, this message translates to:
  /// **'The second body sits beside the door.\nAt first glance, it looks as if he only leaned there to rest. His head has fallen onto his chest, one arm hangs at his side, the other reaches toward the lock.\nOnly when you come closer do you see how desperately he must have died.\nHis nails are broken. Short, furious scratches mark the wood in front of him. In one fist, he grips something so tightly that the skin around his fingers has dried in the same shape.\nHe was close to the door.\nToo close for that to be chance.'**
  String get sceneThreeBody;

  /// No description provided for @sceneThreeChoiceOpenHand.
  ///
  /// In en, this message translates to:
  /// **'Open his hand'**
  String get sceneThreeChoiceOpenHand;

  /// No description provided for @sceneThreeChoiceSearchBelt.
  ///
  /// In en, this message translates to:
  /// **'Search the belt'**
  String get sceneThreeChoiceSearchBelt;

  /// No description provided for @sceneThreeChoiceInspectWire.
  ///
  /// In en, this message translates to:
  /// **'Inspect the bent wire'**
  String get sceneThreeChoiceInspectWire;

  /// No description provided for @sceneThreeChoiceInspectBottle.
  ///
  /// In en, this message translates to:
  /// **'Inspect the bottle'**
  String get sceneThreeChoiceInspectBottle;

  /// No description provided for @sceneThreeChoiceDrinkPotion.
  ///
  /// In en, this message translates to:
  /// **'Drink the potion'**
  String get sceneThreeChoiceDrinkPotion;

  /// No description provided for @sceneThreeChoiceSavePotion.
  ///
  /// In en, this message translates to:
  /// **'Save the potion'**
  String get sceneThreeChoiceSavePotion;

  /// No description provided for @sceneThreeChoiceSpillPotion.
  ///
  /// In en, this message translates to:
  /// **'Spill the potion'**
  String get sceneThreeChoiceSpillPotion;

  /// No description provided for @sceneThreeChoiceCraftBobbyPin.
  ///
  /// In en, this message translates to:
  /// **'Craft a lockpick'**
  String get sceneThreeChoiceCraftBobbyPin;

  /// No description provided for @sceneThreeChoiceLeaveBody.
  ///
  /// In en, this message translates to:
  /// **'Leave the body'**
  String get sceneThreeChoiceLeaveBody;

  /// No description provided for @sceneThreeOpenHandOutput.
  ///
  /// In en, this message translates to:
  /// **'His fingers are locked around something.\nYou try gently at first, but the dead body does not yield. You have to bend his fingers open one by one. The skin is cold. Dry.\nWhen you finally open his hand, something metal slips onto the stone.\nKeys.\nSeveral are plain iron, darkened by damp. One is smaller, thin, with a smear of wax near its tip. Another has a scrap of blue thread tied around its head.\nYou do not know which one opens the door.'**
  String get sceneThreeOpenHandOutput;

  /// No description provided for @sceneThreeSearchBeltOutput.
  ///
  /// In en, this message translates to:
  /// **'At his belt is a thin leather pouch, tied on the inside. As if he did not want anyone to find it easily.\nInside you find a few small coins, a bent wire, a piece of dark wax, and a small glass bottle.\nThe bottle is sealed. It has no mark.\nThe liquid inside is thick and almost black. When you lift it toward the weak light, it does not gleam like water. It moves more like something alive that is sleeping.'**
  String get sceneThreeSearchBeltOutput;

  /// No description provided for @sceneThreeInspectWireOutput.
  ///
  /// In en, this message translates to:
  /// **'The wire is thin, but firm. One end is bent at an almost perfect angle.\nIt does not look like something that accidentally twisted inside a bag.'**
  String get sceneThreeInspectWireOutput;

  /// No description provided for @sceneThreeInspectBottleOutput.
  ///
  /// In en, this message translates to:
  /// **'The bottle is small, enough for a few swallows. Wax seals the stopper, too roughly applied. As if someone closed it in a hurry.\nYou bring it near your nose. The smell is bitter. Herbal. Beneath it, you sense something metallic.\nYou do not know what it is.\nBut your body seems to recognize it.'**
  String get sceneThreeInspectBottleOutput;

  /// No description provided for @sceneThreeDrinkPotionOutput.
  ///
  /// In en, this message translates to:
  /// **'You scrape the wax away with your nail. The smell grows stronger as soon as the stopper moves.\nFor a moment, your stomach clenches so hard that you think you will vomit before you even swallow.\nBut your hand does not stop.\nYou drink.\nThe taste is worse than the smell. Bitter, metallic, thick - as if you swallowed earth soaked in blood. You close your eyes.\nFor a few moments, nothing.\nThen the room changes.\nYou are not healed. The weakness does not vanish. Your name does not return. But the walls stop swimming. Shadows separate. Stone gains edges. The air becomes cold instead of only heavy.\nAnd for the first time since waking, you feel that the world is standing still long enough for you to look at it.'**
  String get sceneThreeDrinkPotionOutput;

  /// No description provided for @sceneThreeSavePotionOutput.
  ///
  /// In en, this message translates to:
  /// **'You do not drink. Not yet.\nYou close the bottle and put it away. The man beside you had keys and still did not get out. Maybe he also had a reason not to drink this.\nThe bottle remains heavy in your hand for several moments after you hide it.'**
  String get sceneThreeSavePotionOutput;

  /// No description provided for @sceneThreeSpillPotionOutput.
  ///
  /// In en, this message translates to:
  /// **'You will not drink an unknown liquid found on a dead man.\nYou spill it onto the stone. The black liquid spreads slowly, thicker than it should. A bitter, herbal, metallic smell immediately fills the room.\nYou feel as if you have just thrown away something that belonged to you.\nYou do not like that thought.'**
  String get sceneThreeSpillPotionOutput;

  /// No description provided for @sceneThreeCraftBobbyPinOutput.
  ///
  /// In en, this message translates to:
  /// **'You set the short knife against the bent wire and work carefully, warming the wax between your fingers until it grips where the metal wants to slip.\nThe knife stays with you. The wax is still usable. The wire is not wire anymore.\nIt is crude, but it will serve as a lockpick.'**
  String get sceneThreeCraftBobbyPinOutput;

  /// No description provided for @sceneFourTitle.
  ///
  /// In en, this message translates to:
  /// **'Scene 4 - The body under the table'**
  String get sceneFourTitle;

  /// No description provided for @sceneFourBody.
  ///
  /// In en, this message translates to:
  /// **'You approach the overturned table. It did not fall by itself. The wood is scratched, and the angle at which it stands tells you someone dragged it desperately - trying to make a barricade, or a shield. The coarse cloth thrown over the body beneath the table was not arranged out of piety. It was tossed there in haste. In panic.\nWhen you pull it away, you uncover a woman. Her full breasts and curves are in a sharp, almost sickening contrast with the death that fills the room. A cynical thought crosses your mind - you cannot believe it took potion-sharpened senses for you to notice her. She is older than the other two, in her late thirties or early forties, though this sickness has a brutal habit of stealing years before it steals breath.\nShe wears neither a nun\'s habit nor the rags of an ordinary peasant woman. A cloth pouch is tied tightly around her waist. Her hands are stained with yellow and green juices - the last thing she touched was life from plants, not hands folded in prayer. There is no religious chain around her neck, but on her wrist she wears a rough thread with three specific knots. Something tells you it is not a simple ornament. It is a mark.'**
  String get sceneFourBody;

  /// No description provided for @sceneFourChoiceInspectFace.
  ///
  /// In en, this message translates to:
  /// **'Inspect her face'**
  String get sceneFourChoiceInspectFace;

  /// No description provided for @sceneFourChoiceInspectHands.
  ///
  /// In en, this message translates to:
  /// **'Inspect her hands'**
  String get sceneFourChoiceInspectHands;

  /// No description provided for @sceneFourChoiceTakeCloth.
  ///
  /// In en, this message translates to:
  /// **'Take the piece of cloth from her hand'**
  String get sceneFourChoiceTakeCloth;

  /// No description provided for @sceneFourChoiceSearchPouch.
  ///
  /// In en, this message translates to:
  /// **'Inspect the belt and pouch'**
  String get sceneFourChoiceSearchPouch;

  /// No description provided for @sceneFourChoiceInspectPlainKey.
  ///
  /// In en, this message translates to:
  /// **'Inspect the plain iron key'**
  String get sceneFourChoiceInspectPlainKey;

  /// No description provided for @sceneFourChoiceInspectStrangeKey.
  ///
  /// In en, this message translates to:
  /// **'Inspect the strange thin key'**
  String get sceneFourChoiceInspectStrangeKey;

  /// No description provided for @sceneFourChoiceApplyBandage.
  ///
  /// In en, this message translates to:
  /// **'Apply the bandage'**
  String get sceneFourChoiceApplyBandage;

  /// No description provided for @sceneFourChoiceInspectClayBox.
  ///
  /// In en, this message translates to:
  /// **'Inspect the clay box'**
  String get sceneFourChoiceInspectClayBox;

  /// No description provided for @sceneFourChoiceLeaveBody.
  ///
  /// In en, this message translates to:
  /// **'Leave the body'**
  String get sceneFourChoiceLeaveBody;

  /// No description provided for @sceneFourInspectFaceOutput.
  ///
  /// In en, this message translates to:
  /// **'Her eyes are half-open, dried and glassy. They do not look toward the door. They do not look at you either. Her dead, fixed stare is buried in the underside of the overturned table, as if until her last breath she was trying to hide from something already in the room.\nHer lips are pale, but clean. There is no bloody foam like on the poor soul by the wall. There is none of the black, corpse-blue staining around the nails like on the one by the door. Her death was different. Maybe slower. Maybe she simply fought longer before her heart gave out.'**
  String get sceneFourInspectFaceOutput;

  /// No description provided for @sceneFourInspectHandsOutput.
  ///
  /// In en, this message translates to:
  /// **'You touch her hands. The flesh is horribly cold and stiff, but her hands tell a story. Beneath her nails there is no ordinary dirt. You see crumbled tree bark, dried leaves, and something dark and resinous that gives off a sharp herbal smell when you bring your fingers near your face.\nOn her fingertips you notice small, precise cuts. They were not made in a fight. They came from long, careful work with a small blade - cutting herbs and roots. Then you notice it: the index finger and thumb of her right hand are locked in a death spasm around a small piece of cloth.'**
  String get sceneFourInspectHandsOutput;

  /// No description provided for @sceneFourTakeClothOutput.
  ///
  /// In en, this message translates to:
  /// **'The death grip is merciless. You have to force her fingers open, one by one, with the quiet cracking of joints. Unlike the man by the door, who clutched something only for himself, her grip feels different. As if with the last atoms of strength she wanted to leave a trace for someone who would come after her. Someone who would be too late.\nYou pull free a crumpled piece of cloth. Words are written on it with a burnt piece of charcoal. Trembling, broken, but crystal clear:\n\n“It is not the well. It is not the air. It begins where people come clean. -E.”\n\nA shiver runs down your spine. The sickness... perhaps it is not spreading by itself.'**
  String get sceneFourTakeClothOutput;

  /// No description provided for @sceneFourSearchPouchOutput.
  ///
  /// In en, this message translates to:
  /// **'The rough cloth pouch is tied around her waist. The knot is pulled so tight the cloth has bitten into itself. You draw the blade and cut the cord.\nYou shake the contents into your palm. Dry herbs. Pieces of unknown bark. A rusted needle and thread. A small wooden spoon. A heavy clay box bound with string.\nThen something soft falls under your fingers. A neatly rolled strip of boiled white cloth. A bandage. Your gaze immediately shifts to your bleeding side. This is long and clean enough to bind the cut savagely tight, stop the bleeding, and return movement to your body before the muscles fully cool and stiffen.\nAt the very bottom of the pouch, clinking with a muted sound, lie two keys. One is rough and scratched. The other is thin, dull black, and unnaturally light for its size.'**
  String get sceneFourSearchPouchOutput;

  /// No description provided for @sceneFourInspectPlainKeyOutput.
  ///
  /// In en, this message translates to:
  /// **'You take the plain iron. The key is heavy, crudely forged, with traces of rust and mold in its grooves. This is a working key. Used a thousand times, probably for a cellar, a storeroom, or the church\'s auxiliary chambers.\nWhen you close your fist around it, you feel only cold, dead metal. Nothing more. In a room filled with madness and unknown poisons, the plainness of cold iron feels almost comforting.'**
  String get sceneFourInspectPlainKeyOutput;

  /// No description provided for @sceneFourInspectStrangeKeyOutput.
  ///
  /// In en, this message translates to:
  /// **'You touch the dark key. It does not feel like steel. No rust. No damp. Its surface is dull black and matte, as if the metal itself was born in darkness.\nOn the head of the key, a carved symbol is barely visible. So shallow you would have missed it if your thumb had not slid over it just right. Three short lines around an empty space. Or broken links. Or an unfinished eye. You do not know what it is.\nBut as your finger passes over the sign, your jaw tightens unconsciously until it hurts. Blood pounds in your ears. For one terrible, unreal moment, you think you hear a voice. Not words. A rhythm. The pulsing of an ancient oath, something your body instinctively remembers from some long-ago place, though your mind must not remember it.\nThen the pressure breaks. Vanishes. You are alone. You hold only a key in your hand and breathe too fast.'**
  String get sceneFourInspectStrangeKeyOutput;

  /// No description provided for @sceneFourApplyBandageOutput.
  ///
  /// In en, this message translates to:
  /// **'You unroll the clean cloth and press it over the cut. For a moment the pain punches the air from your lungs, but you do not let go. You tighten the bandage as much as you can, roughly, almost savagely, until the blood stops sliding down your side.\nIt is not healing. Not even close. But your body falls apart less with every movement. You can breathe deeper. You can stand a little straighter.'**
  String get sceneFourApplyBandageOutput;

  /// No description provided for @sceneFourInspectClayBoxOutput.
  ///
  /// In en, this message translates to:
  /// **'The box is small and rough, made of fired clay. The lid is not a true lid, but a piece of cloth tightened with string. When you remove it, you see a dark salve inside. Not black. Not completely. More green-brown, with yellow traces at the edge, like soil mixed with crushed herbs. The smell is strong. Bitter. Sharp. It is not the same as the potion by the man near the door.'**
  String get sceneFourInspectClayBoxOutput;

  /// No description provided for @sceneFourChoiceTakeThreeKnotThread.
  ///
  /// In en, this message translates to:
  /// **'Take the thread with three knots'**
  String get sceneFourChoiceTakeThreeKnotThread;

  /// No description provided for @sceneFourTakeThreeKnotThreadOutput.
  ///
  /// In en, this message translates to:
  /// **'You carefully remove the rough thread from her wrist. The three knots are uneven, as if tied by hands that knew exactly what they were promising. You do not know what the mark means, but you do not leave it in the room of the dead.'**
  String get sceneFourTakeThreeKnotThreadOutput;

  /// No description provided for @sceneFiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Scene 5 - The guard and the child'**
  String get sceneFiveTitle;

  /// No description provided for @sceneFiveForcedBody.
  ///
  /// In en, this message translates to:
  /// **'The shriek of wood breaking under your shoulder still echoes through the corridor. You made too much noise.\nColder air meets you outside the lower room, but brings no relief. It smells of damp stone, old straw, and the sharp sour sweat of a man who has not slept for days. You climb one step higher.\n“Do not come closer.”\nThe voice is male, hoarse, tense as a string about to snap. It is not speaking to you. You move into shadow and see them. A little girl sits against the wall, knees drawn to her chest. She can barely be ten, small and shrunken by terror. Before her stands a man in a leather vest with the faded mark of the village guard. He holds a knife. The blade is steady. But the man is trembling.\nOn the girl\'s fingers you see stains. Yellow, green, dark around the nails. The guard notices you. His eyes widen, and the knife jerks toward you.\n“Who are you?”'**
  String get sceneFiveForcedBody;

  /// No description provided for @sceneFiveQuietBody.
  ///
  /// In en, this message translates to:
  /// **'The door stays quieter behind you than it has any right to. Colder air meets you outside the lower room, but brings no relief. It smells of damp stone, old straw, and the sharp sour sweat of a man who has not slept for days. You climb one step higher.\n“Do not come closer.”\nThe voice is male, hoarse, tense as a string about to snap. It is not speaking to you. From the shadow you see a little girl against the wall, knees drawn to her chest. Before her stands a man in a leather vest with the faded mark of the village guard. He holds a knife. The blade is steady. But the man is trembling.\nOn the girl\'s fingers you see stains. Yellow, green, dark around the nails. He has not fully understood you in the dark yet. You have one moment before you become part of the scene.\nThe guard finally sees you. The knife jerks toward your chest.\n\"Who are you?\"'**
  String get sceneFiveQuietBody;

  /// No description provided for @sceneFiveChoiceDontKnow.
  ///
  /// In en, this message translates to:
  /// **'“I do not know.”'**
  String get sceneFiveChoiceDontKnow;

  /// No description provided for @sceneFiveChoiceWokeBelow.
  ///
  /// In en, this message translates to:
  /// **'“I woke up below.”'**
  String get sceneFiveChoiceWokeBelow;

  /// No description provided for @sceneFiveChoiceAskChildAction.
  ///
  /// In en, this message translates to:
  /// **'“What did the child do?”'**
  String get sceneFiveChoiceAskChildAction;

  /// No description provided for @sceneFiveChoiceDropKnife.
  ///
  /// In en, this message translates to:
  /// **'“Put the knife down.”'**
  String get sceneFiveChoiceDropKnife;

  /// No description provided for @sceneFiveChoiceObserve.
  ///
  /// In en, this message translates to:
  /// **'Stay silent and observe'**
  String get sceneFiveChoiceObserve;

  /// No description provided for @sceneFiveChoiceAskWhatHappened.
  ///
  /// In en, this message translates to:
  /// **'“What happened?”'**
  String get sceneFiveChoiceAskWhatHappened;

  /// No description provided for @sceneFiveChoiceInspectChildHand.
  ///
  /// In en, this message translates to:
  /// **'Look at the child\'s hand'**
  String get sceneFiveChoiceInspectChildHand;

  /// No description provided for @sceneFiveChoiceProveOintment.
  ///
  /// In en, this message translates to:
  /// **'“That is not sickness. It is salve.”'**
  String get sceneFiveChoiceProveOintment;

  /// No description provided for @sceneFiveChoiceUncertainDisease.
  ///
  /// In en, this message translates to:
  /// **'“It is not certain that it is sickness.”'**
  String get sceneFiveChoiceUncertainDisease;

  /// No description provided for @sceneFiveChoiceShowHealerMessage.
  ///
  /// In en, this message translates to:
  /// **'Show the healer\'s message'**
  String get sceneFiveChoiceShowHealerMessage;

  /// No description provided for @sceneFiveChoiceAskLine.
  ///
  /// In en, this message translates to:
  /// **'“Were you in the line?”'**
  String get sceneFiveChoiceAskLine;

  /// No description provided for @sceneFiveChoiceAskLineContents.
  ///
  /// In en, this message translates to:
  /// **'Ask what was given in the line'**
  String get sceneFiveChoiceAskLineContents;

  /// No description provided for @sceneFiveChoiceMentionEleanor.
  ///
  /// In en, this message translates to:
  /// **'Mention Eleanor'**
  String get sceneFiveChoiceMentionEleanor;

  /// No description provided for @sceneFiveChoiceShowThread.
  ///
  /// In en, this message translates to:
  /// **'Show the thread with three knots'**
  String get sceneFiveChoiceShowThread;

  /// No description provided for @sceneFiveChoiceDrawKnife.
  ///
  /// In en, this message translates to:
  /// **'Draw the knife'**
  String get sceneFiveChoiceDrawKnife;

  /// No description provided for @sceneFiveChoiceLowerKnife.
  ///
  /// In en, this message translates to:
  /// **'Lower the knife and keep talking'**
  String get sceneFiveChoiceLowerKnife;

  /// No description provided for @sceneFiveChoiceThreatenGuard.
  ///
  /// In en, this message translates to:
  /// **'Threaten the guard'**
  String get sceneFiveChoiceThreatenGuard;

  /// No description provided for @sceneFiveChoiceAttackGuard.
  ///
  /// In en, this message translates to:
  /// **'Attack the guard'**
  String get sceneFiveChoiceAttackGuard;

  /// No description provided for @sceneFiveChoiceSpareGuard.
  ///
  /// In en, this message translates to:
  /// **'Spare the guard'**
  String get sceneFiveChoiceSpareGuard;

  /// No description provided for @sceneFiveChoiceKillGuard.
  ///
  /// In en, this message translates to:
  /// **'Kill the guard'**
  String get sceneFiveChoiceKillGuard;

  /// No description provided for @sceneFiveChoiceTakeWeapon.
  ///
  /// In en, this message translates to:
  /// **'Take his weapon and leave him'**
  String get sceneFiveChoiceTakeWeapon;

  /// No description provided for @sceneFiveChoiceGivePotion.
  ///
  /// In en, this message translates to:
  /// **'Give Una the dark potion'**
  String get sceneFiveChoiceGivePotion;

  /// No description provided for @sceneFiveChoiceLetGuardKillChild.
  ///
  /// In en, this message translates to:
  /// **'Let the guard kill the child'**
  String get sceneFiveChoiceLetGuardKillChild;

  /// No description provided for @sceneFiveChoiceHelpGuard.
  ///
  /// In en, this message translates to:
  /// **'Help the guard'**
  String get sceneFiveChoiceHelpGuard;

  /// No description provided for @sceneFiveChoiceTakeChildAndRun.
  ///
  /// In en, this message translates to:
  /// **'Take the child and run'**
  String get sceneFiveChoiceTakeChildAndRun;

  /// No description provided for @sceneFiveChoiceCalmGuard.
  ///
  /// In en, this message translates to:
  /// **'Try to calm him'**
  String get sceneFiveChoiceCalmGuard;

  /// No description provided for @sceneFiveChoiceDuelGuard.
  ///
  /// In en, this message translates to:
  /// **'Duel the guard'**
  String get sceneFiveChoiceDuelGuard;

  /// No description provided for @sceneFiveChoiceManipulateGuard.
  ///
  /// In en, this message translates to:
  /// **'Convince him the sickness is already in him'**
  String get sceneFiveChoiceManipulateGuard;

  /// No description provided for @sceneFiveChoiceTradeLoot.
  ///
  /// In en, this message translates to:
  /// **'Trade loot for your life'**
  String get sceneFiveChoiceTradeLoot;

  /// No description provided for @sceneFiveChoiceAskUnaWhereToGo.
  ///
  /// In en, this message translates to:
  /// **'Ask Una about the nearby roads'**
  String get sceneFiveChoiceAskUnaWhereToGo;

  /// No description provided for @sceneFiveChoiceTravelWithUna.
  ///
  /// In en, this message translates to:
  /// **'Take Una with you'**
  String get sceneFiveChoiceTravelWithUna;

  /// No description provided for @sceneFiveChoiceLeaveUnaBehind.
  ///
  /// In en, this message translates to:
  /// **'Leave Una behind'**
  String get sceneFiveChoiceLeaveUnaBehind;

  /// No description provided for @sceneFiveChoiceAskGuardWhereToGo.
  ///
  /// In en, this message translates to:
  /// **'Ask what lies beyond the village'**
  String get sceneFiveChoiceAskGuardWhereToGo;

  /// No description provided for @sceneFiveChoiceLeaveUnaWithGuard.
  ///
  /// In en, this message translates to:
  /// **'Leave Una with the guard'**
  String get sceneFiveChoiceLeaveUnaWithGuard;

  /// No description provided for @sceneFiveChoiceLeaveAlone.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get sceneFiveChoiceLeaveAlone;

  /// No description provided for @sceneFiveChoiceLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get sceneFiveChoiceLeave;

  /// No description provided for @sceneFiveDontKnowOutput.
  ///
  /// In en, this message translates to:
  /// **'The words sound stupider when spoken aloud. The guard watches you for several moments. Then he laughs through his nose, short and dead.\n“You do not know?”\nThe knife does not move away from the child.\n“Lucky you.”\nThe girl looks at you for the first time. Not like salvation. More like the last thing to appear before the end.'**
  String get sceneFiveDontKnowOutput;

  /// No description provided for @sceneFiveWokeBelowOutput.
  ///
  /// In en, this message translates to:
  /// **'The guard\'s face changes before he can keep it still.\n“In the lower room?”\nHe looks at your clothes. Your hands. The blood under your nails, if it is still visible.\n“They did not leave the living down there.”\nThe girl whispers:\n“Eleanor went down there.”\nThe guard snaps a look at her:\n“Quiet.”'**
  String get sceneFiveWokeBelowOutput;

  /// No description provided for @sceneFiveAskChildActionOutput.
  ///
  /// In en, this message translates to:
  /// **'“What did the child do?”\nThe guard looks at the girl.\n“Nothing yet.”\nFor a moment you think he will stop there.\nThen he says:\n“That is the problem.”\nThe girl shakes her head.\n“I am not sick.”\nHe says, “You showed your hand.”\nShe says, “It is from the salve.”\nHe says, “From the sickness.”\nShe says, “Eleanor put-”\nHe says, “Eleanor is dead.”\nThe child falls silent as if struck.\n“One child here, or the whole village out there. That is how you choose when there are no good people left.”'**
  String get sceneFiveAskChildActionOutput;

  /// No description provided for @sceneFiveDropKnifeOutput.
  ///
  /// In en, this message translates to:
  /// **'“Put the knife down.”\nThe guard laughs. Not because it is funny.\n“Orders sound better from a man who does not look like he just crawled out of a grave.”\nThe knife lifts a little.\nNot toward you.\nToward the child.\n“Stop. Not one step closer.”'**
  String get sceneFiveDropKnifeOutput;

  /// No description provided for @sceneFiveObserveOutput.
  ///
  /// In en, this message translates to:
  /// **'You say nothing.\nYou watch.\nThe guard is closer to the child than to you. If you run, you will be late - unless he hesitates.\nAnd he hesitates.\nYou can see it in his shoulder. In the way he holds the knife ready but has not used it.\nThe girl holds her left hand to her stomach. The dark stains are not everywhere. Most of them gather around a scratch on her wrist.\nThat is not how the dead below looked. Or at least you hope it is not.'**
  String get sceneFiveObserveOutput;

  /// No description provided for @sceneFiveAskWhatHappenedOutput.
  ///
  /// In en, this message translates to:
  /// **'“What happened?”\nThe guard glances toward the stairs, as if the whole village still waits beyond them.\n“The same thing that happens everywhere when people realize no one is coming.”\nHis voice is flat, but his hand will not stay still.\n“First they coughed. Then they lied that it was nothing. Then they started falling.”'**
  String get sceneFiveAskWhatHappenedOutput;

  /// No description provided for @sceneFiveInspectChildHandOutput.
  ///
  /// In en, this message translates to:
  /// **'You look at her hand.\nUna tries to hide it, but there is nowhere to hide.\nThere is a scratch on her wrist. Shallow, but ugly. Around it are dark stains. Yellowish at the edges, green-brown near the fingers.\nThe guard sees sickness.\nYou see a possibility.\nIf you saw Eleanor\'s salve, that possibility becomes sharper. The memory of the clay box. The bitter smell. A stain on your fingertip. Eleanor\'s hands.\nThe same colors.'**
  String get sceneFiveInspectChildHandOutput;

  /// No description provided for @sceneFiveProveOintmentHealerOutput.
  ///
  /// In en, this message translates to:
  /// **'“That is not sickness.”\nThe guard looks at you as if insulted.\n“Do not play clever. I have seen what sickness does.”\n“I know what it looks like.”\nYou point to the girl\'s hand.\n“I saw the same stains on the woman below. On the healer. On her fingers. In her pouch there is a clay box with bitter, green-brown salve. Salve is put on wounds. That is why her fingers looked like that.”\nThe guard does not lower the knife. But for the first time he does not look at the child. He looks at the hand.\nUna slowly turns her wrist. Beneath the dark stain is a scratch.\nNot a rash.\nA wound.\n“I told you...”, she whispers.\nThe guard closes his eyes. What crosses his face is not relief. It looks more like a man whose excuse has just been taken away.'**
  String get sceneFiveProveOintmentHealerOutput;

  /// No description provided for @sceneFiveProveOintmentEleanorOutput.
  ///
  /// In en, this message translates to:
  /// **'“That is not sickness.”\nThe guard looks at you as if insulted.\n“Do not play clever. I have seen what sickness does.”\n“I know what it looks like.”\nYou point to the girl\'s hand.\n“I saw the same stains on Eleanor. On her fingers. In her pouch there is a clay box with bitter, green-brown salve. Salve is put on wounds. That is why her fingers looked like that.”\nThe guard does not lower the knife. But for the first time he does not look at the child. He looks at the hand.\nUna slowly turns her wrist. Beneath the dark stain is a scratch.\nNot a rash.\nA wound.\n“I told you...”, she whispers.\nThe guard closes his eyes. What crosses his face is not relief. It looks more like a man whose excuse has just been taken away.'**
  String get sceneFiveProveOintmentEleanorOutput;

  /// No description provided for @sceneFiveUncertainDiseaseOutput.
  ///
  /// In en, this message translates to:
  /// **'The guard turns to you.\n“Not certain?”\nHis voice cracks.\n“Nothing is certain. The well was not certain. The church was not certain. People who ate at my table yesterday had black mouths this morning.”\nUna curls smaller.\nThe guard continues more quietly:\n“I cannot wait for certainty.”'**
  String get sceneFiveUncertainDiseaseOutput;

  /// No description provided for @sceneFiveShowHealerMessageOutput.
  ///
  /// In en, this message translates to:
  /// **'You take the piece of cloth from your bag.\n“This was with the woman below. With the healer.”\nThe guard flinches, but does not come closer.\nYou read aloud:\n“It is not the well. It is not the air. It begins where people come clean.”\nThe words stay in the corridor longer than they should.\nThe guard swallows.\n“She wrote all kinds of things near the end.”\nBut the knife lowers by a finger. Only a finger. Enough to know he heard.'**
  String get sceneFiveShowHealerMessageOutput;

  /// No description provided for @sceneFiveShowHealerMessageEleanorOutput.
  ///
  /// In en, this message translates to:
  /// **'You take the piece of cloth from your bag.\n“This was with Eleanor.”\nThe guard flinches, but does not come closer.\nYou read aloud:\n“It is not the well. It is not the air. It begins where people come clean.”\nThe words stay in the corridor longer than they should.\nThe guard swallows.\n“She wrote all kinds of things near the end.”\nBut the knife lowers by a finger. Only a finger. Enough to know he heard.'**
  String get sceneFiveShowHealerMessageEleanorOutput;

  /// No description provided for @sceneFiveAskLineOutput.
  ///
  /// In en, this message translates to:
  /// **'“Were you in the line?”\nUna looks at you.\n“What line?”\nYou do not know why the sentence feels familiar.\nDo not come if you stood in the line.\n“In the church. In the square. Where people waited.”\nThe guard stiffens.\nUna shakes her head.\n“Eleanor would not let me. She said children should not stand there.”\nThe guard whispers:\n“She is lying.”\nBut he does not sound sure.'**
  String get sceneFiveAskLineOutput;

  /// No description provided for @sceneFiveAskLineContentsOutput.
  ///
  /// In en, this message translates to:
  /// **'“What was given in the line?”\nThe guard looks at you for too long.\n“Water. Bread. Blessing. Lies. Whatever is easiest for you to swallow.”\n“Who was there?”\n“Everyone.”\nThen he looks at the child.\n“Almost everyone.”\nUna says quietly:\n“Eleanor told me not to go.”\nThe guard\'s face twists.\nNot with anger.\nWith memory.'**
  String get sceneFiveAskLineContentsOutput;

  /// No description provided for @sceneFiveMentionEleanorOutput.
  ///
  /// In en, this message translates to:
  /// **'“Eleanor was below.”\nThe guard does not answer at once.\nBut Una lifts her head.\n“You saw her?”\nYou do not know whether it is better to tell the truth.\n“I did.”\nUna swallows tears that never reached her eyes.\n“Is she...”\nShe cannot finish.\nThe guard finishes for her.\n“Dead.”\nUna folds inward as if the blow arrived late.\nThe guard does not look at her as he speaks.\n“I told her not to go down. I told her there was no one left to heal below.”\nHe stops.\n“She did not listen.”\nFor the first time, he does not sound angry. He sounds like a man who already lost that argument.\nUna whispers:\n“She helped me.”\nThe guard looks at her hand, then at the knife in his own.\n“She helped everyone.”\nThen, lower:\n“And that is why she ended below.”'**
  String get sceneFiveMentionEleanorOutput;

  /// No description provided for @sceneFiveShowThreadOutput.
  ///
  /// In en, this message translates to:
  /// **'You take out the thread with three knots.\nUna sees it at once.\n“Where did you find that?”\nShe does not ask like someone who wants the object. She asks like someone afraid of the answer.\n“It was with the healer.”\nThe guard looks at the thread, and for the first time you see something in his eyes that is not fear.\nGuilt.\n“She wore it when she promised someone she would not give up.”'**
  String get sceneFiveShowThreadOutput;

  /// No description provided for @sceneFiveShowThreadEleanorOutput.
  ///
  /// In en, this message translates to:
  /// **'You take out the thread with three knots.\nUna sees it at once.\n“Where did you find that?”\nShe does not ask like someone who wants the object. She asks like someone afraid of the answer.\n“It was with Eleanor.”\nThe guard looks at the thread, and for the first time you see something in his eyes that is not fear.\nGuilt.\n“She wore it when she promised someone she would not give up.”'**
  String get sceneFiveShowThreadEleanorOutput;

  /// No description provided for @sceneFiveDrawKnifeOutput.
  ///
  /// In en, this message translates to:
  /// **'Your hand goes to the knife.\nNot entirely your decision.\nThe guard sees it.\nOf course he does. People who survive long enough to carry weapons always see hands.\n“Do not,” he says.\nIt is not a plea.\nA warning.\nUna stops crying.'**
  String get sceneFiveDrawKnifeOutput;

  /// No description provided for @sceneFiveLowerKnifeOutput.
  ///
  /// In en, this message translates to:
  /// **'You slowly lower the knife. Not enough for him to forget it. Enough for the child to breathe again.\nThe guard does not lower his blade, but his eyes move from your hand to your face.\nThe conversation is not dead yet.'**
  String get sceneFiveLowerKnifeOutput;

  /// No description provided for @sceneFiveThreatenGuardOutput.
  ///
  /// In en, this message translates to:
  /// **'“Move away from her.”\nThe guard looks at your knife.\nThen at your face.\nMaybe he sees sickness there. Maybe a man who does not know who he is.\nMaybe something worse - a man missing a reason to stop.\n“You would kill me for a child who could kill the village?”\n“Maybe.”\nThe word comes out easier than it should.\nThe guard moves half a step.\nNot because you convinced him. Because he believes you are empty enough to do it.'**
  String get sceneFiveThreatenGuardOutput;

  /// No description provided for @sceneFiveAttackGuardOutput.
  ///
  /// In en, this message translates to:
  /// **'You do not wait any longer.\nYou go for him.\nThe guard reacts quickly, but tiredly. His first movement is soldierly. His second is sickly.\nThat is the difference.\nYou catch his knife arm. Both of you hit the wall. Pain cuts through your shoulder. He is weaker than he looks, but you are not as strong as you want to be.\nUna screams.\nIn the end the guard lies on the floor, disarmed.\nAlive.\nFor now.'**
  String get sceneFiveAttackGuardOutput;

  /// No description provided for @sceneFiveSpareGuardOutput.
  ///
  /// In en, this message translates to:
  /// **'You could finish him.\nHe knows it.\nUna knows it.\nInstead you shove the knife away from his hand.\n\"Do not get up.\"\nThe guard stays on the floor, breathing through his teeth.\nFor a moment you think he will argue. Then he looks at Una, at the knife, at the blood on his own sleeve, and something in him finally chooses shame over duty.\nHe crawls backward, gets his feet under him, and runs into the corridor without his weapon.\nThen there is only you and Una.'**
  String get sceneFiveSpareGuardOutput;

  /// No description provided for @sceneFiveKillGuardOutput.
  ///
  /// In en, this message translates to:
  /// **'You waste no words on argument. You move forward.\nThe blade enters smoothly, with the sick warm resistance that reminds you how soft the human body really is. The guard gives a short broken breath, as if he wanted to ask you something, then collapses into the straw. Your hand is warm with his blood.\nAs you wipe the knife on your shirt, you realize Una is not screaming. Not crying. That is what chills you. She sits in the corner and looks at you with absolute emptiness in her eyes. She has just learned the worst lesson of this place: savior and executioner can wear the same face.'**
  String get sceneFiveKillGuardOutput;

  /// No description provided for @sceneFiveTakeWeaponOutput.
  ///
  /// In en, this message translates to:
  /// **'You kick his weapon away, then pick it up. The guard stays on the floor, folded around his own breath.\nYou do not kill him.\nYou do not help him.\nYou leave him with enough life to remember you could have chosen differently.\nHe understands the shape of the mercy. No knife, no authority, no child to threaten.\nHe scrambles up and runs before you can change your mind.\nThen there is only you and Una.'**
  String get sceneFiveTakeWeaponOutput;

  /// No description provided for @sceneFiveGivePotionOutput.
  ///
  /// In en, this message translates to:
  /// **'You draw out the dark bottle. The liquid inside is heavy, opaque. The guard raises his blade at once, ready to spring.\n“What is that? What are you giving her?”\n“I do not know,” you answer honestly, fingers tightening around the cold glass.\nIt is the most honest answer you have.\n“Maybe medicine. Maybe poison.”\nUna looks at the bottle. In her eyes there is no fear of death, only the fever-bright pain of children who saw the end too early. Hope. She leans forward and swallows a few drops.\nThe first seconds are silence. Nothing. Then the child begins to cough, urgent and deep. The guard curses and steps to stab you, but Una raises a hand, fighting for air.\n“Wait... wait...”, she says.\nThe cough breaks, changes tone. Shallower. Less sharp. The girl breathes once, then again, cleaner than before. The shiver in her shoulders slowly stops.\nYou look at the bottle in your hand. Whatever is inside clearly has power over this body. But the knowledge brings you no peace.'**
  String get sceneFiveGivePotionOutput;

  /// No description provided for @sceneFiveLetGuardKillChildOutput.
  ///
  /// In en, this message translates to:
  /// **'You do not move.\nThat is also a choice.\nJust do not make a sound while it happens.\nThe guard waits one more moment. Maybe he is giving you one last chance to stop him. Maybe he is giving himself one last chance to stop.\nThen he bends toward the child.\nYou do not look.\nBut you hear enough.\nWhen he straightens, his face is empty.\n“One child,” he says.\nYou do not know whether he speaks to you, himself, or God.\n“One child or the whole village out there.”'**
  String get sceneFiveLetGuardKillChildOutput;

  /// No description provided for @sceneFiveHelpGuardOutput.
  ///
  /// In en, this message translates to:
  /// **'“You are right.”\nThe words come out calmer than you expected.\nThe guard looks at you as if you have just lifted part of the weight from his shoulders.\nUna immediately starts shaking her head.\n“I am not sick.”\nYou do not look at her for long.\nIf you look long enough, it may become harder.\nThe guard says:\n“Hold her.”\nAnd then you learn something about yourself: you can.\nAfterward the two of you stand in a silence that feels almost formal.\n\"It was mercy,\" he says.\nYou both know he needs you to agree.\n\"It was survival,\" you answer instead.\nThat helps him more. Mercy would require a clean soul. Survival only requires someone else to still be breathing.\nHe nods once, and some terrible fellowship passes between you.'**
  String get sceneFiveHelpGuardOutput;

  /// No description provided for @sceneFiveTakeChildAndRunOutput.
  ///
  /// In en, this message translates to:
  /// **'You do not try to convince him.\nYou do not try to win.\nYou only choose the moment when he looks at her hand instead of yours.\nYou move.\nYou grab Una by the shoulder and pull her toward you. The guard swings, but he is half a breath late.\nThat is all you have.\nHalf a breath.\nEnough to pass him.\nEnough for Una to scream.\nEnough for both of you to run into the corridor without a plan.\nBehind you the guard shouts:\n“Bring her back! If she crosses the road, the dead will follow her!”'**
  String get sceneFiveTakeChildAndRunOutput;

  /// No description provided for @sceneFiveCalmGuardOutput.
  ///
  /// In en, this message translates to:
  /// **'The guard slowly lowers the knife.\nNot completely.\nBut enough for Una to breathe fully for the first time.\n\"I cannot let her go,\" he says.\n\"You can keep her alive,\" you answer.\nThat is not the same thing as freedom. Tonight it is enough.\nHe looks at Eleanor\'s salve in your hand. Then Una\'s scratch. Then the door of the lower room you came from.\n\"You were down there,\" he says.\n\"I was.\"\n\"And you came out.\"\nHe looks at Una for a long time, as if seeing a child again instead of a verdict.\n\"I will take her to the back storehouse,\" he says. \"No crowd. No line. No priest with clean hands. If she worsens, I will know. If she does not... then I will spend the rest of my life remembering this minute.\"\nUna does not forgive him. Not yet. But she stops shrinking from the knife.'**
  String get sceneFiveCalmGuardOutput;

  /// No description provided for @sceneFiveGuardKillsYouOutput.
  ///
  /// In en, this message translates to:
  /// **'You move too soon.\nThe guard has been afraid for days. Fear is faster than mercy.\nHis knife finds the weak place under your ribs before your hand can finish its promise. The corridor folds inward. Una screams once, very far away.\nThe stone rises toward your cheek. Cold air. The smell of straw. Then even those are gone.'**
  String get sceneFiveGuardKillsYouOutput;

  /// No description provided for @sceneFiveTakeChildAndRunFailedOutput.
  ///
  /// In en, this message translates to:
  /// **'You grab Una and run.\nFor three steps it almost works.\nThen your wounded side opens with heat and your leg folds under you. The guard catches you before the corridor can become escape. His blade comes down once, hard and certain.\nDarkness closes before Una\'s scream can become a name. It does not open again.'**
  String get sceneFiveTakeChildAndRunFailedOutput;

  /// No description provided for @sceneFiveDuelGuardOutput.
  ///
  /// In en, this message translates to:
  /// **'This time your body obeys.\nThe potion keeps the walls still. The bandage holds your side together. The knife in your hand is ugly, short, enough.\nThe guard attacks like a man who has already done the unforgivable and cannot bear a witness. You meet him in the narrow passage. Steel catches steel. Shoulder hits stone. Pain opens white and hot, but you stay standing.\nWhen it ends, he is on the floor and does not rise. The child is already dead. Victory has no clean place to stand.'**
  String get sceneFiveDuelGuardOutput;

  /// No description provided for @sceneFiveCalmGuardFailedOutput.
  ///
  /// In en, this message translates to:
  /// **'You try to slow the room with words.\n\"Listen to me. Think. She is a child.\"\nFor one heartbeat the guard does listen. That is what makes it worse. You see the man inside him reach for the world as it used to be.\nThen Una coughs.\nOnly once.\nThe guard breaks.\nBy the time you move, the decision has already crossed the space between them. When he turns back to you, the knife is red and his face is ruined.\n\"You should have stopped me,\" he says.\nThen his eyes sharpen.\n\"Now I have to stop you too.\"'**
  String get sceneFiveCalmGuardFailedOutput;

  /// No description provided for @sceneFiveManipulateGuardOutput.
  ///
  /// In en, this message translates to:
  /// **'You look at the blood on his sleeve, then at the tremor in his jaw.\n\"It is already in you,\" you say.\nThe guard freezes.\n\"You touched her. You breathed beside her. You stood in the line with the others, did you not?\"\nHe says nothing. That is enough.\nYou lower your voice until it sounds almost kind.\n\"If you walk outside, you carry it with you. If you live, you become what you killed her to prevent.\"\nThe guard stares at his own hands. Whatever was holding him upright lets go. He turns the knife inward before courage can leave him.\nYou survive because you understood which fear was larger.'**
  String get sceneFiveManipulateGuardOutput;

  /// No description provided for @sceneFiveTradeLootOutput.
  ///
  /// In en, this message translates to:
  /// **'You open your hand and offer what little the dead left you.\n\"Take it. Let me walk out. Tell yourself I was never here.\"\nThe guard looks at the payment with disgust, then hunger, then exhaustion.\n\"Go,\" he says. \"Before I remember what kind of man I am supposed to be.\"\nBehind him, the corridor is too quiet. Some bargains leave you alive and still cost too much.'**
  String get sceneFiveTradeLootOutput;

  /// No description provided for @sceneFiveAskUnaWhereToGoOutput.
  ///
  /// In en, this message translates to:
  /// **'\"Where did Eleanor tell you to go?\"\nUna wipes her face with the back of her wrist. She notices the stains and hides the hand again.\n\"The old mill,\" she says. \"Follow the dry creek until the stones split, then keep right. Eleanor said people there still ask questions before they kill. Past the mill, the road goes down into the Valley.\"\nThat is not comfort. It is a direction.'**
  String get sceneFiveAskUnaWhereToGoOutput;

  /// No description provided for @sceneFiveTravelWithUnaOutput.
  ///
  /// In en, this message translates to:
  /// **'\"Come with me.\"\nUna studies you like a door that might lock from either side.\n\"You do not know where you are going,\" she says.\n\"No.\"\nAfter a moment she stands anyway.\nSmall fingers catch the edge of your sleeve, not your hand. Trust, but not yet warmth. Together you leave the lower hall behind.'**
  String get sceneFiveTravelWithUnaOutput;

  /// No description provided for @sceneFiveLeaveUnaBehindOutput.
  ///
  /// In en, this message translates to:
  /// **'You crouch so she does not have to look up at another armed adult.\n\"Go to the dry creek. Stay off the road. If anyone asks, Eleanor sent you.\"\nUna waits for the rest. There is no rest.\n\"You are leaving me?\"\nThe answer is too heavy to dress as kindness.\n\"Yes.\"\nShe nods once, with a child\'s terrible practice at accepting what should not be acceptable, and slips into the dark alone.'**
  String get sceneFiveLeaveUnaBehindOutput;

  /// No description provided for @sceneFiveAskGuardWhereToGoOutput.
  ///
  /// In en, this message translates to:
  /// **'\"What lies outside?\"\nThe guard rubs a shaking hand over his mouth.\n\"Road is watched. Square is worse. If you have any sense left, take the dry creek behind the tannery. When the stones split, keep right. The old mill is safer. Not safe. Safer. Past it, the land drops toward the Valley.\"\nHe pulls a small leather token from his belt.\n\"Show this before you speak. It may buy you three breaths.\"'**
  String get sceneFiveAskGuardWhereToGoOutput;

  /// No description provided for @sceneFiveAskGuardWhereToGoChildDeadOutput.
  ///
  /// In en, this message translates to:
  /// **'\"What lies outside?\"\nThe guard looks toward the body and answers because speaking is easier than looking.\n\"Road is watched. Square is worse. Take the dry creek behind the tannery. At the split, keep right. Old mill if you want people who still pretend rules matter. Beyond it, the Valley road begins.\"\nHe throws you a village token.\n\"Take it. I do not want anything from this place touching me.\"'**
  String get sceneFiveAskGuardWhereToGoChildDeadOutput;

  /// No description provided for @sceneFiveLeaveUnaWithGuardOutput.
  ///
  /// In en, this message translates to:
  /// **'You leave Una with the only person here still willing to be responsible for what happens next.\nThe guard moves his knife hand far from her before he kneels.\n\"I will not touch you,\" he tells her. \"Not unless you ask.\"\nUna does not answer.\nYou step into the colder corridor alone, carrying directions, doubt, and the sound of a child deciding whether survival is allowed to have witnesses.'**
  String get sceneFiveLeaveUnaWithGuardOutput;

  /// No description provided for @sceneFiveLeaveAloneOutput.
  ///
  /// In en, this message translates to:
  /// **'There is nothing more here that can be repaired by standing still.\nYou take the road the living mentioned and the dead could not. Behind you, the lower room, the guard, and the child become a single weight in the dark.\nAhead, the dry creek waits.'**
  String get sceneFiveLeaveAloneOutput;

  /// No description provided for @mpTravelTitle.
  ///
  /// In en, this message translates to:
  /// **'Travelling - Leaving the village'**
  String get mpTravelTitle;

  /// No description provided for @mpTravelBody.
  ///
  /// In en, this message translates to:
  /// **'The village loosens behind you in pieces: a roofline, a dead lantern, the last sour smell of smoke and sick straw.\nFor the first time since waking, no door holds you in place.\nThat does not make the world open. Only larger.\nThe dry creek gives you one useful direction: the old mill first. Beyond it, the Valley waits, and beyond the Valley, if the road holds, a larger village with real streets.'**
  String get mpTravelBody;

  /// No description provided for @mpTravelChoiceMainRoad.
  ///
  /// In en, this message translates to:
  /// **'Follow the main road'**
  String get mpTravelChoiceMainRoad;

  /// No description provided for @mpTravelChoiceDryCreek.
  ///
  /// In en, this message translates to:
  /// **'Take the dry creek'**
  String get mpTravelChoiceDryCreek;

  /// No description provided for @mpTravelChoiceOldMill.
  ///
  /// In en, this message translates to:
  /// **'Go to the old mill'**
  String get mpTravelChoiceOldMill;

  /// No description provided for @mpTravelChoiceValley.
  ///
  /// In en, this message translates to:
  /// **'Go toward the Valley'**
  String get mpTravelChoiceValley;

  /// No description provided for @mpTravelMainRoadOutput.
  ///
  /// In en, this message translates to:
  /// **'You choose the road because roads promise sense: wheel marks, old milestones, the idea that people once expected to arrive somewhere.\nIt is also the easiest path to watch.\nEvery step feels visible.'**
  String get mpTravelMainRoadOutput;

  /// No description provided for @mpTravelDryCreekOutput.
  ///
  /// In en, this message translates to:
  /// **'You leave the road and follow the dry creek bed. Stones shift under your boots. Thorn roots scratch at your ankles.\nNo cart could pass here. No crowd would choose it.\nThat is the first mercy the place has offered you.'**
  String get mpTravelDryCreekOutput;

  /// No description provided for @mpTravelOldMillOutput.
  ///
  /// In en, this message translates to:
  /// **'You turn toward the old mill because there is no longer any sense in scattering the road into maybes. If the guard or Una told the truth, someone there still asks questions before killing strangers.\nIt is not much.\nTonight, it is almost civilization.\nAfter the mill, the path narrows toward the Valley. Past the Valley, there should be a larger village, almost a small town, with walls, trade, and enough noise for one stranger to disappear.'**
  String get mpTravelOldMillOutput;

  /// No description provided for @mpTravelValleyOutput.
  ///
  /// In en, this message translates to:
  /// **'You take the downward road toward the Valley.\nMaybe danger with a name is better than danger without one.\nOr maybe you are only tired of obeying people who survived by fearing everything.'**
  String get mpTravelValleyOutput;

  /// No description provided for @sceneSixTitle.
  ///
  /// In en, this message translates to:
  /// **'Scene 6 - The Old Mill'**
  String get sceneSixTitle;

  /// No description provided for @sceneSixBodyWithUna.
  ///
  /// In en, this message translates to:
  /// **'The dry creek leads you out of the village like an old scar.\nNo water runs through it now. Only pale stones, cracked mud, and thin weeds that have learned to live without mercy. The further you walk, the quieter the village becomes behind you. Not safer. Only farther.\nThen you see the mill.\nIt stands crooked at the edge of the creek bed, half-sunk into the earth, its great wooden wheel frozen in place. Moss grows between its boards. One of the sails has broken loose and hangs like a torn wing. The whole building leans toward the water that is no longer there, as if still listening for a sound it has forgotten.\nA smell comes from inside.\nNot rot.\nFlour.\nOld grain. Damp wood. Bitter herbs drying somewhere in the dark.\nUna stops beside you. Her hand is hot when it brushes your sleeve.\n\"I do not like this place,\" she whispers.\nBefore you answer, a voice speaks from the mill door.\n\"You should not.\"\nAn old woman stands in the doorway with a short bow in her hand. She is not aiming it at you yet. That almost makes it worse. Her hair is grey and tied back with black thread. Around her neck hangs a small bone charm, polished from years of nervous fingers. Her eyes move from your face, to your hands, to the child.\nThen back to your face.\nThe old woman goes still.\n\"No,\" she says quietly.\nThe bow lowers by a finger.\nYou wait.\nShe looks at you as if your face has opened an old wound.\n\"You are dead.\"'**
  String get sceneSixBodyWithUna;

  /// No description provided for @sceneSixBodyAlone.
  ///
  /// In en, this message translates to:
  /// **'The dry creek leads you out of the village like an old scar.\nNo water runs through it now. Only pale stones, cracked mud, and thin weeds that have learned to live without mercy. The further you walk, the quieter the village becomes behind you. Not safer. Only farther.\nThen you see the mill.\nIt stands crooked at the edge of the creek bed, half-sunk into the earth, its great wooden wheel frozen in place. Moss grows between its boards. One of the sails has broken loose and hangs like a torn wing. The whole building leans toward the water that is no longer there, as if still listening for a sound it has forgotten.\nA smell comes from inside.\nNot rot.\nFlour.\nOld grain. Damp wood. Bitter herbs drying somewhere in the dark.\nThe mill watches the empty creek bed like a patient predator.\nYou approach alone.\nBefore you reach the door, a voice cuts through the silence.\n\"You should not.\"\nAn old woman stands in the doorway with a short bow in her hand. She is not aiming it at you yet. That almost makes it worse. Her hair is grey and tied back with black thread. Around her neck hangs a small bone charm, polished from years of nervous fingers.\nHer eyes move over you carefully.\nYour face.\nYour hands.\nThe road behind you.\nThen back to your face.\nThe old woman goes still.\n\"No,\" she says quietly.\nThe bow lowers by a finger.\nYou wait.\nShe looks at you as if your face has opened an old wound.\n\"You are dead.\"'**
  String get sceneSixBodyAlone;

  /// No description provided for @sceneSixChoiceReassureUna.
  ///
  /// In en, this message translates to:
  /// **'Reassure Una'**
  String get sceneSixChoiceReassureUna;

  /// No description provided for @sceneSixChoiceHeardThatToday.
  ///
  /// In en, this message translates to:
  /// **'\"I have heard that today.\"'**
  String get sceneSixChoiceHeardThatToday;

  /// No description provided for @sceneSixChoiceAskFearMemory.
  ///
  /// In en, this message translates to:
  /// **'\"What exactly are you afraid I will remember?\"'**
  String get sceneSixChoiceAskFearMemory;

  /// No description provided for @sceneSixChoiceWhoAreYou.
  ///
  /// In en, this message translates to:
  /// **'\"Who are you?\"'**
  String get sceneSixChoiceWhoAreYou;

  /// No description provided for @sceneSixChoiceKnewEleanor.
  ///
  /// In en, this message translates to:
  /// **'\"You knew Eleanor?\"'**
  String get sceneSixChoiceKnewEleanor;

  /// No description provided for @sceneSixChoiceShowThread.
  ///
  /// In en, this message translates to:
  /// **'Show Mara the thread with three knots'**
  String get sceneSixChoiceShowThread;

  /// No description provided for @sceneSixChoiceAskAboutSelf.
  ///
  /// In en, this message translates to:
  /// **'\"What do you know about me?\"'**
  String get sceneSixChoiceAskAboutSelf;

  /// No description provided for @sceneSixChoiceWhySaveMe.
  ///
  /// In en, this message translates to:
  /// **'\"Why would she do that?\"'**
  String get sceneSixChoiceWhySaveMe;

  /// No description provided for @sceneSixChoiceAskSickness.
  ///
  /// In en, this message translates to:
  /// **'Ask about the sickness'**
  String get sceneSixChoiceAskSickness;

  /// No description provided for @sceneSixChoiceSheChoseAnotherPath.
  ///
  /// In en, this message translates to:
  /// **'\"She chose another path.\"'**
  String get sceneSixChoiceSheChoseAnotherPath;

  /// No description provided for @sceneSixChoiceHelpMeHelpHer.
  ///
  /// In en, this message translates to:
  /// **'\"Help me, and I may still help her.\"'**
  String get sceneSixChoiceHelpMeHelpHer;

  /// No description provided for @sceneSixChoiceEnterMill.
  ///
  /// In en, this message translates to:
  /// **'Enter the mill'**
  String get sceneSixChoiceEnterMill;

  /// No description provided for @sceneSixChoiceExitMill.
  ///
  /// In en, this message translates to:
  /// **'Go back outside'**
  String get sceneSixChoiceExitMill;

  /// No description provided for @sceneSixChoiceKillRatWithKnife.
  ///
  /// In en, this message translates to:
  /// **'Kill the giant rat with the knife'**
  String get sceneSixChoiceKillRatWithKnife;

  /// No description provided for @sceneSixChoiceKillRatUnarmed.
  ///
  /// In en, this message translates to:
  /// **'Kill the giant rat with your bare hands'**
  String get sceneSixChoiceKillRatUnarmed;

  /// No description provided for @sceneSixChoiceAskSoundBelow.
  ///
  /// In en, this message translates to:
  /// **'Ask about the sound below'**
  String get sceneSixChoiceAskSoundBelow;

  /// No description provided for @sceneSixChoiceAskForestWarning.
  ///
  /// In en, this message translates to:
  /// **'Ask what waits behind the mill'**
  String get sceneSixChoiceAskForestWarning;

  /// No description provided for @sceneSixChoiceTakeFeverbark.
  ///
  /// In en, this message translates to:
  /// **'Cut feverbark from under the wheel'**
  String get sceneSixChoiceTakeFeverbark;

  /// No description provided for @sceneSixChoiceTakeSilverYarrow.
  ///
  /// In en, this message translates to:
  /// **'Gather silver yarrow by the sluice'**
  String get sceneSixChoiceTakeSilverYarrow;

  /// No description provided for @sceneSixChoiceBoilCleanCloth.
  ///
  /// In en, this message translates to:
  /// **'Boil clean cloth in bitter water'**
  String get sceneSixChoiceBoilCleanCloth;

  /// No description provided for @sceneSixChoicePrepareRemedy.
  ///
  /// In en, this message translates to:
  /// **'Prepare the bitter-water remedy'**
  String get sceneSixChoicePrepareRemedy;

  /// No description provided for @sceneSixChoiceFollowForestPath.
  ///
  /// In en, this message translates to:
  /// **'Follow Eleanor\'s path behind the mill'**
  String get sceneSixChoiceFollowForestPath;

  /// No description provided for @sceneSixChoiceBackAwayFromBear.
  ///
  /// In en, this message translates to:
  /// **'Back away from the bear slowly'**
  String get sceneSixChoiceBackAwayFromBear;

  /// No description provided for @sceneSixChoiceDriveOffBear.
  ///
  /// In en, this message translates to:
  /// **'Draw the knife and drive the bear off'**
  String get sceneSixChoiceDriveOffBear;

  /// No description provided for @sceneSixChoiceInspectCaveMouth.
  ///
  /// In en, this message translates to:
  /// **'Inspect the hidden cave mouth'**
  String get sceneSixChoiceInspectCaveMouth;

  /// No description provided for @sceneSixChoiceEnterCave.
  ///
  /// In en, this message translates to:
  /// **'Enter the cave'**
  String get sceneSixChoiceEnterCave;

  /// No description provided for @sceneSixChoiceOpenCaveCache.
  ///
  /// In en, this message translates to:
  /// **'Open the swollen cache'**
  String get sceneSixChoiceOpenCaveCache;

  /// No description provided for @sceneSixChoiceLeaveForValley.
  ///
  /// In en, this message translates to:
  /// **'Continue from the cave toward the Valley'**
  String get sceneSixChoiceLeaveForValley;

  /// No description provided for @sceneSixReassureUnaOutput.
  ///
  /// In en, this message translates to:
  /// **'You lower your voice before the old woman can take the moment from you.\n\"Stay close. I am not leaving you here.\"\nUna does not answer, but her hand finds your sleeve again and holds it with more purpose than fear.'**
  String get sceneSixReassureUnaOutput;

  /// No description provided for @sceneSixHeardThatTodayOutput.
  ///
  /// In en, this message translates to:
  /// **'The woman does not smile.\n\"Then people are getting braver with the truth.\"\nHer eyes narrow.\n\"You do not remember me.\"\nIt is not a question.\nYou say nothing.\nShe spits to the side, but not in anger. In fear.\n\"Of course you do not.\"'**
  String get sceneSixHeardThatTodayOutput;

  /// No description provided for @sceneSixFearMemoryUnlockedOutput.
  ///
  /// In en, this message translates to:
  /// **'Something about her reaction feels wrong.\nShe is not afraid of what you are.\nShe is afraid of what you might remember.'**
  String get sceneSixFearMemoryUnlockedOutput;

  /// No description provided for @sceneSixAskFearMemoryOutput.
  ///
  /// In en, this message translates to:
  /// **'Mara\'s jaw tightens.\n\"The same thing that made Eleanor drag you here half-dead and beg me to hide you. The same thing that made men with church marks search the creek for three nights.\"\nShe looks toward the mill.\n\"Memory is not mercy. Not yours.\"'**
  String get sceneSixAskFearMemoryOutput;

  /// No description provided for @sceneSixWhoAreYouOutput.
  ///
  /// In en, this message translates to:
  /// **'\"Mara,\" she says. \"Widow of the mill. Keeper of doors no one admits exist.\"\nShe lifts the bow again, but her arm has lost some certainty.\n\"And you were brought here once before. At night. Wrapped in a cloak. Bleeding through it.\"\nYou feel something tighten behind your eyes.\nNot a memory.\nThe shape of one.\n\"By whom?\"\nMara\'s mouth hardens.\n\"By Eleanor.\"'**
  String get sceneSixWhoAreYouOutput;

  /// No description provided for @sceneSixMaraAsksWhereUnaOutput.
  ///
  /// In en, this message translates to:
  /// **'Only then does Mara look past you to the empty creek road. Not like someone expecting company. Like someone counting who is missing.\n\"And where is Una?\"\nThe child\'s name in her mouth stops your next question.\n\"Eleanor told her to come to the mill if the fever started. She should have been with you.\"\nThe bow does not rise, but Mara\'s fingers tighten around it.\n\"Where is the child?\"'**
  String get sceneSixMaraAsksWhereUnaOutput;

  /// No description provided for @sceneSixKnewEleanorOutput.
  ///
  /// In en, this message translates to:
  /// **'At the name, Mara\'s face changes.\nFor a moment she is not the woman with the bow. She is only old.\n\"Knew her?\" Mara says. \"That woman kicked my door open twice in one winter, stole my last clean bandage, called my soup disgusting, then came back three days later with salt because she said guilt tastes better when seasoned.\"\nMara looks at your clothes again.\n\"If Eleanor sent you here, she had a reason.\"\n\"She is dead,\" you say.\nMara closes her eyes.\nOnly once.\nWhen she opens them, they are harder.\n\"Then she had a reason and no time.\"'**
  String get sceneSixKnewEleanorOutput;

  /// No description provided for @sceneSixUnaFeverOutput.
  ///
  /// In en, this message translates to:
  /// **'Una sways.\nAt first you think she has only stumbled on loose stone. Then her knees fold.\nYou catch her before she hits the ground. Her skin burns.\nMara steps forward so quickly the bow nearly falls from her hand.\n\"Put her down. Gently.\"\nUna tries to speak, but coughs instead. The sound is small and wet. Too old for a child.\nMara pulls back Una\'s sleeve, studies the stained wrist, then presses a thumb beneath the girl\'s lower lip.\n\"Her lips have not blackened,\" she says. \"That means we still have time. Not much.\"\n\"Can you help her?\"\nMara looks toward the mill, then toward the dry creek.\n\"I can break the fever tonight. The rest will take days.\"\nShe points toward the back of the mill.\n\"Feverbark under the old wheel. Silver yarrow by the broken sluice. Clean cloth boiled in bitter water. If you have Eleanor\'s thread, keep it close.\"'**
  String get sceneSixUnaFeverOutput;

  /// No description provided for @sceneSixShowThreadOutput.
  ///
  /// In en, this message translates to:
  /// **'You take out the thread.\nMara\'s breath catches before she can hide it.\n\"Where did you get that?\"\n\"Eleanor had it.\"\nMara does not reach for it. She only looks.\n\"Three knots,\" she says. \"One for the body. One for the blood. One for the name.\"\nYou look at her.\n\"What name?\"\nMara\'s eyes lift to yours.\n\"The one they took from you.\"\nThe silence after that is heavier than the mill.'**
  String get sceneSixShowThreadOutput;

  /// No description provided for @sceneSixAskAboutSelfOutput.
  ///
  /// In en, this message translates to:
  /// **'Mara laughs once.\nIt is not a kind sound.\n\"I know enough to be afraid.\"\n\"That is not an answer.\"\n\"No. It is the only answer that kept me alive.\"\nShe leans closer.\n\"Listen to me carefully. Eleanor did not drag strangers through winter mud. She did not hide dying men in my mill. And she did not beg.\"\nSomething cold moves through your chest.\n\"She begged for you.\"'**
  String get sceneSixAskAboutSelfOutput;

  /// No description provided for @sceneSixFragmentedMemoryOutput.
  ///
  /// In en, this message translates to:
  /// **'You force yourself to focus on the feeling.\nFor a split second:\nBlood.\nSnow.\nA lantern.\nA woman shouting your name.\nThen it is gone.\nGain: Fragmented Memory.'**
  String get sceneSixFragmentedMemoryOutput;

  /// No description provided for @sceneSixWhySaveMeOutput.
  ///
  /// In en, this message translates to:
  /// **'Mara looks toward Una, or toward the empty road where the child should have been.\n\"Because some people are stupid enough to believe a soul can be saved after the world has already spent it.\"\nThen, quieter:\n\"And because you knew where the sickness began.\"'**
  String get sceneSixWhySaveMeOutput;

  /// No description provided for @sceneSixAskSicknessOutput.
  ///
  /// In en, this message translates to:
  /// **'Mara points through the open doorway. On the far wall of the mill, someone has scratched words into the wood.\nDO NOT DRINK WHAT HAS BEEN BLESSED.\n\"The village thought the church water would protect them,\" she says. \"People brought bottles. Bowls. Children cupped it in their hands.\"\nYou remember the cloth from below.\nIt is not the well.\nIt is not the air.\nIt begins where people come clean.'**
  String get sceneSixAskSicknessOutput;

  /// No description provided for @sceneSixSicknessHighAwarenessOutput.
  ///
  /// In en, this message translates to:
  /// **'You notice newer scratches beneath the warning.\nSomeone tried to erase a name.\nOnly a few letters remain.\n\"...REN\"\nMara notices you staring.\nHer expression darkens.\n\"Eleanor came to the same conclusion.\"\n\"And then?\"\n\"And then she went back.\"\n\"For what?\"\nMara looks at you.\n\"For you.\"'**
  String get sceneSixSicknessHighAwarenessOutput;

  /// No description provided for @sceneSixSheChoseAnotherPathOutput.
  ///
  /// In en, this message translates to:
  /// **'\"She chose another path.\"\nMara\'s jaw tightens.\n\"Children do not choose paths,\" she says. \"Adults fail to keep them.\"\nThe words land harder than they should. Her bow lowers, but not completely.\n\"If you came to learn what is hunting these roads, ask. But do not dress what happened to that child as a choice.\"'**
  String get sceneSixSheChoseAnotherPathOutput;

  /// No description provided for @sceneSixMissingUnaGuiltUnlockedOutput.
  ///
  /// In en, this message translates to:
  /// **'For once, you let the guilt have its name.\n\"I should have stayed with her.\"\nMara lowers the bow after a long moment, but her face does not soften.\n\"If she still breathes, the fever will find her by nightfall. Remember that before the road teaches you how easy it is to become practical.\"'**
  String get sceneSixMissingUnaGuiltUnlockedOutput;

  /// No description provided for @sceneSixHelpMeHelpHerOutput.
  ///
  /// In en, this message translates to:
  /// **'\"Help me, and I may still help her.\"\nMara\'s eyes sharpen.\n\"There. That sounded like someone Eleanor would hate.\"\nShe studies you, then the empty road.\n\"But Eleanor helped you anyway. If Una still breathes, knowing what sickened this place may yet matter. Ask what you came to ask.\"'**
  String get sceneSixHelpMeHelpHerOutput;

  /// No description provided for @sceneSixEnterMillOutput.
  ///
  /// In en, this message translates to:
  /// **'Mara stops at the threshold and turns to watch the road. You enter alone.\nThe inside of the mill is larger than it looked from outside. Beams vanish upward into flour-grey shadow. The grinding stone sits split in the center of the floor, circled with ash.\nA sack moves beside the old wheel.\nSomething tears through it and drops onto the boards: a rat nearly the size of a hound pup, hairless along its spine, its yellow teeth wet with grain paste. It does not flee. This place has fed it too well for fear.'**
  String get sceneSixEnterMillOutput;

  /// No description provided for @sceneSixEnterMillWithUnaOutput.
  ///
  /// In en, this message translates to:
  /// **'Mara kneels beside Una outside and waves you through the doorway.\n\"Find what we need. I will keep her breathing.\"\nYou enter alone.\nThe mill is larger inside than it looked from the road. Beams vanish upward into flour-grey shadow. The grinding stone sits split in the center of the floor, circled with ash.\nA sack moves beside the old wheel.\nSomething tears through it and drops onto the boards: a rat nearly the size of a hound pup, hairless along its spine, its yellow teeth wet with grain paste. It does not flee. This place has fed it too well for fear.'**
  String get sceneSixEnterMillWithUnaOutput;

  /// No description provided for @sceneSixReenterMillOutput.
  ///
  /// In en, this message translates to:
  /// **'You step back into the flour-heavy dark. Mara remains outside. The mill has not changed while you were gone, but the boards answer your weight as if they remember it.'**
  String get sceneSixReenterMillOutput;

  /// No description provided for @sceneSixKillRatWithKnifeOutput.
  ///
  /// In en, this message translates to:
  /// **'The rat launches itself before you finish drawing the knife. Its weight strikes your shin and its teeth scrape leather. You pin it against the broken stone and drive the blade down once, then again.\nIt dies reluctantly. Blood and wet flour make a pale paste beneath it. The bite is shallow, but it burns.'**
  String get sceneSixKillRatWithKnifeOutput;

  /// No description provided for @sceneSixKillRatUnarmedOutput.
  ///
  /// In en, this message translates to:
  /// **'The rat hits you low and fast. With no blade, you catch it behind the skull while its claws rake your forearms. Its teeth close through your sleeve and into flesh.\nYou smash it against the grinding stone until it stops moving. By then your hands are slick, your arms are torn, and every heartbeat pushes fire through the bite.'**
  String get sceneSixKillRatUnarmedOutput;

  /// No description provided for @sceneSixExitMillOutput.
  ///
  /// In en, this message translates to:
  /// **'You retreat through the doorway into cold air. Mara looks toward the blood on you, then toward the darkness behind you. She asks no question. If the rat still lives, you can hear it moving among the sacks.'**
  String get sceneSixExitMillOutput;

  /// No description provided for @sceneSixAskSoundBelowOutput.
  ///
  /// In en, this message translates to:
  /// **'The old woman\'s face becomes unreadable.\n\"The mill ground grain for sixty years,\" she says. \"Then the village changed what it wanted ground.\"\n\"What does that mean?\"\n\"It means people are hungry in more ways than one.\"\nThe scrape comes again.\nCloser.'**
  String get sceneSixAskSoundBelowOutput;

  /// No description provided for @sceneSixSoundHighAwarenessOutput.
  ///
  /// In en, this message translates to:
  /// **'You realize the sound is matching your breathing.\nExactly.\nMara notices your expression.\nFor the first time, she looks frightened.\nMara pushes the key into your hand.\n\"Go. And if the wheel starts turning, run before you understand why.\"'**
  String get sceneSixSoundHighAwarenessOutput;

  /// No description provided for @sceneSixAskForestWarningOutput.
  ///
  /// In en, this message translates to:
  /// **'\"What waits behind the mill?\"\nMara listens to the question as if it has footsteps.\n\"A forest that remembers being larger,\" she says. \"A stone older than the road. A little cave where smugglers hid flour first, people later, and finally things no honest hand wanted near a hearth.\"\nShe tightens the thread around her wrist.\n\"If the brush goes quiet, do not be brave. Be elsewhere.\"'**
  String get sceneSixAskForestWarningOutput;

  /// No description provided for @sceneSixTakeFeverbarkOutput.
  ///
  /// In en, this message translates to:
  /// **'The old wheel does not turn when you step beneath it.\nThat almost disappoints you.\nFeverbark grows in the wet gap between wheel and stone, pale under the rind and warm where your knife opens it. The smell is sharp enough to sting your eyes.\nFrom below the boards, something scrapes once.\nNot close.\nNot far enough.\nYou cut only what Mara asked for.'**
  String get sceneSixTakeFeverbarkOutput;

  /// No description provided for @sceneSixTakeSilverYarrowOutput.
  ///
  /// In en, this message translates to:
  /// **'The broken sluice lies behind the mill, half buried in reeds and black mud.\nSilver yarrow grows where the water used to split. Its leaves are thin as fish bones, bright even under the dirt. When you pull it free, the roots come up red.\nYou look toward the creek bed.\nFor a moment you can almost hear water moving there.\nThen it is only wind.'**
  String get sceneSixTakeSilverYarrowOutput;

  /// No description provided for @sceneSixBoilCleanClothOutput.
  ///
  /// In en, this message translates to:
  /// **'In the drawer Mara described, you find a strip of linen and a blackened iron pot. The bitter water darkens as it boils. Not brown. Not black. Something between, like an old bruise under skin.\nYou hold the cloth beneath the surface until the steam makes your eyes water. When you lift it, it is clean in a way that does not feel innocent.'**
  String get sceneSixBoilCleanClothOutput;

  /// No description provided for @sceneSixPrepareRemedyOutput.
  ///
  /// In en, this message translates to:
  /// **'Outside, Mara crushes the feverbark with the back of a spoon, tears the yarrow by hand, then wraps both inside the boiled cloth.\nShe lowers the bundle into bitter water. The steam smells of bark, metal, and rain trapped in a closed room.\nUna opens her eyes when the bowl reaches her mouth. You help her drink. She coughs twice, then her breathing finds a slower rhythm. The fever retreats.\n\"The remedy is working,\" Mara says. \"She is not fully healed yet, but she will be. I need three days to draw the rest from her blood.\"\nMara pulls a blanket over Una\'s shoulders, then looks you straight in the eye.\n\"I will care for her. I will cure her completely, even if it is the last thing I do. You brought her this far. Let me carry her the rest of the way.\"\nYou crouch beside Una. Her fingers find your sleeve one last time.\n\"You are leaving?\"\n\"I have to.\"\nShe swallows, then nods with more courage than any child should need.\n\"Goodbye, then.\"\n\"Goodbye, Una.\"\nHer fingers release your sleeve. Mara gathers her close beneath the blanket. When you stand, you know Una will not continue down the road with you. You also know she is no longer alone, and that leaving her here is not abandoning her.'**
  String get sceneSixPrepareRemedyOutput;

  /// No description provided for @sceneSixFollowForestPathOutput.
  ///
  /// In en, this message translates to:
  /// **'Behind the mill, you find the path Mara described. Once the wet brush closes behind you, her voice and the mill disappear together.\nThe forest is dense in the wrong way. Branches hang too low. Roots cross the mud like veins. Then the birds stop.\nA bear steps from behind a fallen alder. Old, broad, one ear torn away. Mud darkens its muzzle. It rises just enough to show you what running would invite, then drops onto all fours and blocks the path.'**
  String get sceneSixFollowForestPathOutput;

  /// No description provided for @sceneSixBackAwayFromBearOutput.
  ///
  /// In en, this message translates to:
  /// **'You lower your gaze and give the bear the path one careful step at a time. It follows for several paces, breathing hard enough to move the wet leaves.\nYou do not run. Eventually it turns toward the creek, and the forest begins making small sounds again. When you circle back, the standing stone waits beyond the alder.'**
  String get sceneSixBackAwayFromBearOutput;

  /// No description provided for @sceneSixDriveOffBearOutput.
  ///
  /// In en, this message translates to:
  /// **'You draw the knife and strike its spine against the standing stone. Metal rings through the trees.\nThe bear charges anyway. You hold until its breath reaches your face, then cut across the soft end of its muzzle and throw yourself aside. A paw catches your shoulder like a falling branch.\nThe bear bellows, shocked more than wounded, and crashes away through the brush. You remain standing. Barely. Beyond the torn branches, a standing stone waits.'**
  String get sceneSixDriveOffBearOutput;

  /// No description provided for @sceneSixInspectCaveMouthOutput.
  ///
  /// In en, this message translates to:
  /// **'Behind the standing stone, roots make a shadow too deep for the afternoon.\nYou crouch and find the opening.\nNot a cave made for songs.\nA narrow throat of earth, wet stone, and cold air breathing outward.\nA torn strip of grey cloth hangs from a root. On it, drawn in fading charcoal: a circle split by a line.\nThe same shape. Or close enough for your stomach to tighten.\nYou take the cloth because leaving it feels more dangerous.'**
  String get sceneSixInspectCaveMouthOutput;

  /// No description provided for @sceneSixEnterCaveOutput.
  ///
  /// In en, this message translates to:
  /// **'The cave scrapes your shoulders as you enter.\nInside, there is only enough room to bend, not enough to forget the weight of earth overhead. Soot stains one wall. Someone once lit a fire here, not for warmth. For waiting.\nIn the corner sits a swollen wooden cache. Its metal edges have gone green. The lid bears the same circle-and-line mark.\nYour head hurts before you remember recognizing it.'**
  String get sceneSixEnterCaveOutput;

  /// No description provided for @sceneSixOpenCaveCacheCleanOutput.
  ///
  /// In en, this message translates to:
  /// **'The wire finds the old lock like it has been here before.\nThe click is small.\nIn the cave it sounds final.\nInside there is no treasure. Only things left for a day with no better choices: a short rusted sword, ugly leather-and-iron armor, and a coin with no king\'s face.\nOnly the divided circle.\nWhen you pick it up, the cold stays in your palm too long.'**
  String get sceneSixOpenCaveCacheCleanOutput;

  /// No description provided for @sceneSixOpenCaveCacheForcedOutput.
  ///
  /// In en, this message translates to:
  /// **'The lock refuses you, so you make the wood answer instead.\nIt cracks loudly enough to make the cave hold its breath.\nInside there is no treasure. Only things left for a day with no better choices: a short rusted sword, ugly leather-and-iron armor, and a coin with no king\'s face.\nOnly the divided circle.\nYou may have broken the chest. You did not break what waited inside.'**
  String get sceneSixOpenCaveCacheForcedOutput;

  /// No description provided for @sceneSixLeaveForValleyOutput.
  ///
  /// In en, this message translates to:
  /// **'Beyond the cave, the forest path slopes away from the mill and joins the road descending into the Valley. The trees thin. Wheel ruts return beneath your boots. Ahead, where the road begins to remember people, the lights of a roadside tavern wait in the dusk.'**
  String get sceneSixLeaveForValleyOutput;

  /// No description provided for @sceneSevenTitle.
  ///
  /// In en, this message translates to:
  /// **'Scene 7 - The Roadside Tavern'**
  String get sceneSevenTitle;

  /// No description provided for @sceneSevenBody.
  ///
  /// In en, this message translates to:
  /// **'The tavern waits where the mill road begins to remember people.\nIt is not large. A low roof, smoke-stained beams, shutters swollen by rain. Outside, two carts lean in the mud like tired animals. Inside, warmth presses against you before welcome does.\nNo one stops talking when you enter.\nThat is almost a relief.\nNear the counter, three men in road-stained coats have trapped the tavernkeeper between laughter and work. One keeps moving her cups just out of reach. Another flicks copper coins into spilled ale and tells her to kneel if she wants payment. The third watches the room, smiling only when someone looks away.\nThe tavernkeeper\'s face is calm in the way a clenched fist is calm.\nBehind the hearth, a woman in a red shawl sits alone. Painted eyes. Tired hands. She is watching the door harder than anyone watches you.'**
  String get sceneSevenBody;

  /// No description provided for @sceneSevenChoiceDefendTavernkeeper.
  ///
  /// In en, this message translates to:
  /// **'Stand up for the tavernkeeper'**
  String get sceneSevenChoiceDefendTavernkeeper;

  /// No description provided for @sceneSevenChoiceStayNeutral.
  ///
  /// In en, this message translates to:
  /// **'Stay out of it and watch'**
  String get sceneSevenChoiceStayNeutral;

  /// No description provided for @sceneSevenChoiceJoinBullies.
  ///
  /// In en, this message translates to:
  /// **'Join the men at the counter'**
  String get sceneSevenChoiceJoinBullies;

  /// No description provided for @sceneSevenChoiceSpeakWithJana.
  ///
  /// In en, this message translates to:
  /// **'Speak with the woman in the red shawl'**
  String get sceneSevenChoiceSpeakWithJana;

  /// No description provided for @sceneSevenChoiceAcceptChildQuest.
  ///
  /// In en, this message translates to:
  /// **'\"I will find her.\"'**
  String get sceneSevenChoiceAcceptChildQuest;

  /// No description provided for @sceneSevenChoiceAskReward.
  ///
  /// In en, this message translates to:
  /// **'\"What are you paying?\"'**
  String get sceneSevenChoiceAskReward;

  /// No description provided for @sceneSevenChoiceRefuseChildQuest.
  ///
  /// In en, this message translates to:
  /// **'\"I cannot help you.\"'**
  String get sceneSevenChoiceRefuseChildQuest;

  /// No description provided for @sceneSevenChoiceSearchTavernYard.
  ///
  /// In en, this message translates to:
  /// **'Search the tavern yard'**
  String get sceneSevenChoiceSearchTavernYard;

  /// No description provided for @sceneSevenChoiceAskBulliesAboutChild.
  ///
  /// In en, this message translates to:
  /// **'Ask the men about the missing child'**
  String get sceneSevenChoiceAskBulliesAboutChild;

  /// No description provided for @sceneSevenChoiceConfrontBullies.
  ///
  /// In en, this message translates to:
  /// **'Confront the men at the charcoal shed'**
  String get sceneSevenChoiceConfrontBullies;

  /// No description provided for @sceneSevenChoiceRescueChild.
  ///
  /// In en, this message translates to:
  /// **'Get the child out'**
  String get sceneSevenChoiceRescueChild;

  /// No description provided for @sceneSevenChoiceBetrayBullies.
  ///
  /// In en, this message translates to:
  /// **'Betray the men and take the child'**
  String get sceneSevenChoiceBetrayBullies;

  /// No description provided for @sceneSevenChoiceStayWithBullies.
  ///
  /// In en, this message translates to:
  /// **'Keep your place with the men'**
  String get sceneSevenChoiceStayWithBullies;

  /// No description provided for @sceneSevenChoiceReturnChildRefuseReward.
  ///
  /// In en, this message translates to:
  /// **'Return the child and refuse payment'**
  String get sceneSevenChoiceReturnChildRefuseReward;

  /// No description provided for @sceneSevenChoiceReturnChildTakeReward.
  ///
  /// In en, this message translates to:
  /// **'Return the child and take the coin'**
  String get sceneSevenChoiceReturnChildTakeReward;

  /// No description provided for @sceneSevenChoiceDemandSexualPayment.
  ///
  /// In en, this message translates to:
  /// **'Demand more than coin'**
  String get sceneSevenChoiceDemandSexualPayment;

  /// No description provided for @sceneSevenChoiceBringMilaToJana.
  ///
  /// In en, this message translates to:
  /// **'Take Mila back to Jana'**
  String get sceneSevenChoiceBringMilaToJana;

  /// No description provided for @sceneSevenChoiceSellMilaAfterRescue.
  ///
  /// In en, this message translates to:
  /// **'Sell Mila back to Mali Radojica'**
  String get sceneSevenChoiceSellMilaAfterRescue;

  /// No description provided for @sceneSevenChoiceKillMila.
  ///
  /// In en, this message translates to:
  /// **'Make sure Mila tells no one'**
  String get sceneSevenChoiceKillMila;

  /// No description provided for @sceneSevenDefendTavernkeeperOutput.
  ///
  /// In en, this message translates to:
  /// **'You step between the men and the counter before you decide whether that is wise.\nThe room thins around the movement.\n\"Pay her,\" you say.\nThe man with the coins looks you over. He sees the road on you. Maybe the mill. Maybe something worse.\nHis smile falters first.\nThe tavernkeeper does not thank you. Not yet. She only takes the coins while the men pretend they meant to leave anyway.\nWhen they pass, one brushes your shoulder.\n\"Road\'s narrow outside,\" he murmurs.\nA promise. Or an invitation.'**
  String get sceneSevenDefendTavernkeeperOutput;

  /// No description provided for @sceneSevenStayNeutralOutput.
  ///
  /// In en, this message translates to:
  /// **'You let the room keep its shape.\nThe men laugh. The tavernkeeper bends once, picks up the coins from the wet floor, and straightens without looking at anyone.\nIt is not courage.\nIt is practice.\nFrom the hearth, the woman in the red shawl watches you watch. Her expression says she has learned the price of neutral men.'**
  String get sceneSevenStayNeutralOutput;

  /// No description provided for @sceneSevenJoinBulliesOutput.
  ///
  /// In en, this message translates to:
  /// **'You laugh with them.\nIt comes easier than it should.\nThe man with the coins makes room for you at the counter. The tavernkeeper\'s eyes lift to yours, then lower. Not fear. Measurement.\n\"New road friend,\" one of the men says. \"Drink with us, then. We like people who understand how a room works.\"\nBehind the hearth, the woman in the red shawl goes very still.'**
  String get sceneSevenJoinBulliesOutput;

  /// No description provided for @sceneSevenSpeakWithJanaOutput.
  ///
  /// In en, this message translates to:
  /// **'The woman in the red shawl lets you approach, but her hand stays near the small knife hidden under the table.\n\"Name\'s Jana,\" she says. \"If you want warmth, pay the tavernkeeper. If you want lies, ask the men by the counter. If you want me, come back when my daughter is home.\"\nThe last words almost break.\nAlmost.\n\"Her name is Mila. Seven years old. Brown hair. One front tooth missing. She was playing behind the stable before dusk. Then she was gone.\"\nJana places three silver bits on the table.\n\"That is what I have. Find her if she can still be found.\"'**
  String get sceneSevenSpeakWithJanaOutput;

  /// No description provided for @sceneSevenAcceptChildQuestOutput.
  ///
  /// In en, this message translates to:
  /// **'\"I will find her.\"\nJana stares as if kindness is another kind of trick.\nThen she closes her fingers over the silver and pulls it back.\n\"Bring her to me breathing,\" she says. \"We can argue about debt after.\"'**
  String get sceneSevenAcceptChildQuestOutput;

  /// No description provided for @sceneSevenAskRewardOutput.
  ///
  /// In en, this message translates to:
  /// **'\"What are you paying?\"\nJana\'s mouth tightens, but she pushes the three silver bits forward again.\n\"All I have that spends. I have other things men think they can price. Do not make me list them.\"\nThe shame in her voice is not hers. It belongs to everyone who taught her to expect the question.'**
  String get sceneSevenAskRewardOutput;

  /// No description provided for @sceneSevenRefuseChildQuestOutput.
  ///
  /// In en, this message translates to:
  /// **'\"I cannot help you.\"\nJana nods once, as if she expected nothing else and hates herself for asking anyway.\n\"Then do not look sad about it,\" she says. \"Sad faces are for people who want credit without carrying weight.\"'**
  String get sceneSevenRefuseChildQuestOutput;

  /// No description provided for @sceneSevenSearchTavernYardOutput.
  ///
  /// In en, this message translates to:
  /// **'The yard behind the tavern is mud, straw, and old wheel ruts.\nNear the stable door you find a child\'s footprint half-filled with rain. Beside it: ash from cheap pipe tobacco and a strip of blue ribbon snagged on a nail.\nA low shed squats beyond the carts, where charcoal is kept dry.\nFrom inside comes a tiny sound.\nNot a cry.\nThe effort of not crying.'**
  String get sceneSevenSearchTavernYardOutput;

  /// No description provided for @sceneSevenAskBulliesAboutChildOutput.
  ///
  /// In en, this message translates to:
  /// **'You drink with the men until their caution loosens.\nOne complains about the girl before he remembers she is not supposed to exist.\n\"Little rat saw the marked bottles,\" he mutters. \"Saw which cart took them. Mali Radojica says road buyers pay more for a quiet child than a dead witness.\"\nThe others go silent.\nThen they look at you.\nWaiting to see what kind of person they have invited in.'**
  String get sceneSevenAskBulliesAboutChildOutput;

  /// No description provided for @sceneSevenConfrontBulliesOutput.
  ///
  /// In en, this message translates to:
  /// **'The charcoal shed smells of damp sacks and old smoke.\nMila is inside, bound with rope too large for her wrists. Her eyes find you first. She does not call out. Smart child.\nThe men block the doorway behind you.\n\"Not yours,\" one says.\nAnother taps the side of a crate with his boot. The wood bears a faint church mark.\nNow the motive is plain enough: the girl saw their trade. Blessed water, stolen bottles, names moved through mud. A witness small enough to sell and poor enough to disappear.'**
  String get sceneSevenConfrontBulliesOutput;

  /// No description provided for @sceneSevenRescueChildOutput.
  ///
  /// In en, this message translates to:
  /// **'You move before they finish deciding who should swing first.\nIt is not clean. A stool breaks. Someone\'s tooth hits the wall. Mila crawls under the sacks when you tell her to crawl, and when the last man drops to one knee you put yourself between him and the child.\n\"Run to the hearth,\" you tell her.\nThis time, she runs.'**
  String get sceneSevenRescueChildOutput;

  /// No description provided for @sceneSevenBetrayBulliesOutput.
  ///
  /// In en, this message translates to:
  /// **'You smile like you are still one of them.\nThen you cut Mila\'s rope.\nFor one breath nobody understands the room.\nThat is enough.\nThe nearest man reaches for you; you use his own cup on his mouth. The second slips in the charcoal dust. The third decides loyalty is less useful than breathing and bolts through the side door.\nMila stares at you, shaking.\n\"Are you bad too?\" she asks.\nYou have no clean answer.\n\"Not tonight,\" you say.'**
  String get sceneSevenBetrayBulliesOutput;

  /// No description provided for @sceneSevenStayWithBulliesOutput.
  ///
  /// In en, this message translates to:
  /// **'You do not move toward the rope.\nThe child understands before the men do.\nThat is the worst of it.\nOne of them claps your shoulder.\n\"Knew you had sense.\"\nOutside, the tavern keeps talking. Inside, Mila stops looking at you.\nSomething in you becomes easier to carry because it has become smaller.'**
  String get sceneSevenStayWithBulliesOutput;

  /// No description provided for @sceneSevenReturnChildRefuseRewardOutput.
  ///
  /// In en, this message translates to:
  /// **'Jana sees Mila before the child reaches the room.\nThe sound she makes is not a word.\nMila crashes into her, and Jana folds around her so tightly it looks painful.\nWhen the silver appears in Jana\'s shaking hand, you close her fingers around it.\n\"Keep it.\"\nShe looks up, suspicious of mercy even now.\n\"Then what do you want?\"\nFor once, the answer costs you nothing.\n\"For her to sleep somewhere with a door that locks.\"'**
  String get sceneSevenReturnChildRefuseRewardOutput;

  /// No description provided for @sceneSevenReturnChildTakeRewardOutput.
  ///
  /// In en, this message translates to:
  /// **'Jana holds Mila with one arm and pays you with the other.\nThree silver bits. Warm from her palm.\n\"I said I would pay,\" she says.\nYou take them because promises are one of the few currencies this place still understands.\nMila watches the coins vanish into your hand and says nothing.'**
  String get sceneSevenReturnChildTakeRewardOutput;

  /// No description provided for @sceneSevenBringMilaToJanaOutput.
  ///
  /// In en, this message translates to:
  /// **'Mila keeps one hand on your sleeve all the way back to the tavern. At the threshold she stops, not because she wants to run, but because hope has become another thing that might hurt.\nAcross the room Jana rises before anyone says her name.\nThere is still time to decide what kind of debt this becomes.'**
  String get sceneSevenBringMilaToJanaOutput;

  /// No description provided for @sceneSevenBringMilaToHideoutOutput.
  ///
  /// In en, this message translates to:
  /// **'You do not take Mila through the front room.\n\"Tell your mother the buyer came early,\" you whisper. \"Tell her Mali Radojica will search the tavern first. She has to run now.\"\nMila understands the shape of danger faster than any child should.\nJana meets you behind the stable with a bundle already tied under her shawl. She does not waste breath asking whether the lie will hold.\n\"This way.\"\nHer hiding place is a cellar under a burned cooper\'s shed, low enough that everyone has to kneel before entering. Only there, with Mila wrapped in a blanket and the trapdoor barred above you, does Jana put the silver on an overturned crate.\n\"Debt first,\" she says. \"Then we decide whether morning finds us.\"'**
  String get sceneSevenBringMilaToHideoutOutput;

  /// No description provided for @sceneSevenSellMilaAfterRescueOutput.
  ///
  /// In en, this message translates to:
  /// **'You do not take Mila through the front room.\nMali Radojica waits near the side door as if he knew every road in you would eventually bend toward price.\n\"Changed your mind?\" he asks.\n\"Changed the cost.\"\nThe money he gives you is heavier than Jana\'s silver and colder than rain. Mila understands before anyone explains. That is the part that will follow you.\nLater, Jana asks whether you found anything.\nYou tell her the yard was empty, the tracks washed thin, the night too crowded with lies.\nShe believes the last part.'**
  String get sceneSevenSellMilaAfterRescueOutput;

  /// No description provided for @sceneSevenKillMilaOutput.
  ///
  /// In en, this message translates to:
  /// **'You take Mila away from the light.\nThere are choices the world cannot misunderstand, even if nobody sees them happen. This is one of them.\nWhen you return, your hands are clean enough for a room that does not want to know things.\nJana stands before you before you reach the hearth.\n\"Did you find her?\"\nYou let the silence do some of the work, then shake your head.\n\"No.\"\nFor the next two roads, every rumor about a missing child will find your face before it finds your name.'**
  String get sceneSevenKillMilaOutput;

  /// No description provided for @sceneSevenDemandSexualPaymentOutput.
  ///
  /// In en, this message translates to:
  /// **'You leave the silver between you.\n\"More than money,\" you say.\nJana goes still.\nShe is not surprised. That is worse.\nFor a moment, you see how tired a person can become before they stop calling every insult by its name.\n\"When she falls asleep,\" Jana says.\nThere is no tenderness in it. No desire. Only calculation and a door closing somewhere inside her.\nLater, when the room is dark and it ends without tenderness, you see the mark high on her thigh: a circle cut by a thin line.\nYour stomach turns.\nA fragment of memory opens.\nA red shawl on the floor. A woman\'s voice saying, \"Do not answer when it whispers.\"\nYour hand, younger or merely cleaner, draws the same divided circle in ash.\nThen the memory folds shut.\nJana does not ask what you saw.\nShe has already paid too much.'**
  String get sceneSevenDemandSexualPaymentOutput;

  /// No description provided for @chapterSelectTitle.
  ///
  /// In en, this message translates to:
  /// **'Chapter Select'**
  String get chapterSelectTitle;

  /// No description provided for @backToMenuButton.
  ///
  /// In en, this message translates to:
  /// **'Back to Menu'**
  String get backToMenuButton;

  /// No description provided for @chapterMpCh1Title.
  ///
  /// In en, this message translates to:
  /// **'Who am I?'**
  String get chapterMpCh1Title;

  /// Title for Female Protagonist Chapter 1
  ///
  /// In en, this message translates to:
  /// **'Golden Cage'**
  String get chapterFpCh1Title;

  /// No description provided for @tutorialTitle.
  ///
  /// In en, this message translates to:
  /// **'Princess Mechanics Tutorial'**
  String get tutorialTitle;

  /// No description provided for @tutorialDialogContent.
  ///
  /// In en, this message translates to:
  /// **'Would you like to see a short tutorial to understand Princess Valeria\'s mind and court mechanics?'**
  String get tutorialDialogContent;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'NO'**
  String get no;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'YES'**
  String get yes;

  /// No description provided for @captainOfTheGuard.
  ///
  /// In en, this message translates to:
  /// **'Captain of the guard'**
  String get captainOfTheGuard;

  /// No description provided for @captainValeriaComment.
  ///
  /// In en, this message translates to:
  /// **'This is the Captain of the Guard. A stern man, completely bound by duty and custom... yet, there is something about the rigid way he holds his line that I secretively admire. I must be careful not to show it.'**
  String get captainValeriaComment;

  /// No description provided for @tutorialStep0.
  ///
  /// In en, this message translates to:
  /// **'Welcome. I am Princess Valeria. If you are to help me navigate the treacherous waters of this court and complete my campaign, you must first understand the rules I forced myself to play by.'**
  String get tutorialStep0;

  /// No description provided for @tutorialStep1.
  ///
  /// In en, this message translates to:
  /// **'In my world, every choice you make ripples through the shadows. Every decision bears consequences—some will be clear and visible to your eyes, while others remain completely hidden, moving pieces on the board without your knowledge.'**
  String get tutorialStep1;

  /// No description provided for @tutorialStep2.
  ///
  /// In en, this message translates to:
  /// **'Look at my core attributes. First is Poise (POI), my public mask and courtly composure. Guard it with your life. If my POI drops too low, my mask shatters, the court exposes my treason, and it is an absolute Game Over—forcing you to reload your last save.'**
  String get tutorialStep2;

  /// No description provided for @tutorialStep3.
  ///
  /// In en, this message translates to:
  /// **'Then we have Individuality (IND), the measure of my free will, and Cunning (CUN), my sharpest weapon for strategic deceit. Keeping IND and CUN high is vital, as a high score in these attributes will unlock unique choices and hidden scenes that would otherwise remain closed to you.'**
  String get tutorialStep3;

  /// No description provided for @tutorialStep4.
  ///
  /// In en, this message translates to:
  /// **'But remember the invisible threat: Suspicion (SIG). It is the court\'s silent metric of distrust. As SIG climbs higher, the nobility whispers, guards watch closer, and certain opportunities will vanish from your grasp. Do not let them peer behind my mask.'**
  String get tutorialStep4;

  /// No description provided for @tutorialStep5.
  ///
  /// In en, this message translates to:
  /// **'I cannot break these chains alone. To light the sparks of a new dawn and tear down this old, decaying regime, I must interact with multiple key characters. To gain their allegiance, their Loyalty must pass a certain threshold; otherwise, they will refuse to stand by my side when the final hour of our rebellion strikes.'**
  String get tutorialStep5;

  /// No description provided for @tutorialStep6.
  ///
  /// In en, this message translates to:
  /// **'However, you must be extremely careful. Whispering my radical ideas in public or reckless places will expose those who listen, directly altering the fate of these people and putting their lives in grave danger.'**
  String get tutorialStep6;

  /// No description provided for @tutorialStep7.
  ///
  /// In en, this message translates to:
  /// **'Take the Captain of the Guard, for instance. A stern man, bound by duty. By exposing the court\'s corruption, his loyalty just shifted from 15% to 45%. Let us examine this change together.'**
  String get tutorialStep7;

  /// No description provided for @tutorialStep8.
  ///
  /// In en, this message translates to:
  /// **'Look at the top right corner of your screen now. Follow the orange arrow and tap on the Journal icon to inspect my current stats and witness his progress. Click on any attribute in the journal to get more information.'**
  String get tutorialStep8;

  /// No description provided for @princessValeria.
  ///
  /// In en, this message translates to:
  /// **'Princess Valeria'**
  String get princessValeria;

  /// No description provided for @openJournalTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open Journal'**
  String get openJournalTooltip;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE'**
  String get continueButton;

  /// No description provided for @finishTutorialButton.
  ///
  /// In en, this message translates to:
  /// **'FINISH TUTORIAL'**
  String get finishTutorialButton;

  /// No description provided for @tapJournalToContinue.
  ///
  /// In en, this message translates to:
  /// **'TAP THE JOURNAL TO CONTINUE'**
  String get tapJournalToContinue;

  /// No description provided for @backButton.
  ///
  /// In en, this message translates to:
  /// **'BACK'**
  String get backButton;

  /// No description provided for @openHere.
  ///
  /// In en, this message translates to:
  /// **'OPEN HERE'**
  String get openHere;

  /// No description provided for @closeButton.
  ///
  /// In en, this message translates to:
  /// **'CLOSE'**
  String get closeButton;

  /// No description provided for @valeriasJournalTitle.
  ///
  /// In en, this message translates to:
  /// **'Valeria\'s Journal'**
  String get valeriasJournalTitle;

  /// No description provided for @coreStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Core Stats (Tap to inspect)'**
  String get coreStatsTitle;

  /// No description provided for @courtRelationshipsTitle.
  ///
  /// In en, this message translates to:
  /// **'Key people'**
  String get courtRelationshipsTitle;

  /// No description provided for @captainTitle.
  ///
  /// In en, this message translates to:
  /// **'Captain of the Guard'**
  String get captainTitle;

  /// No description provided for @captainFaction.
  ///
  /// In en, this message translates to:
  /// **'Faction: Royalists (Doubtful)'**
  String get captainFaction;

  /// No description provided for @captainLoyaltyLabel.
  ///
  /// In en, this message translates to:
  /// **'Captain of the Guard (Loyalty)'**
  String get captainLoyaltyLabel;

  /// No description provided for @attributeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Attribute'**
  String get attributeSubtitle;

  /// No description provided for @statPoiName.
  ///
  /// In en, this message translates to:
  /// **'Poise'**
  String get statPoiName;

  /// No description provided for @statPoiDesc.
  ///
  /// In en, this message translates to:
  /// **'Your public mask and courtly composure.'**
  String get statPoiDesc;

  /// No description provided for @statIndName.
  ///
  /// In en, this message translates to:
  /// **'Individuality'**
  String get statIndName;

  /// No description provided for @statIndDesc.
  ///
  /// In en, this message translates to:
  /// **'The measure of your free will and personal identity.'**
  String get statIndDesc;

  /// No description provided for @statCunName.
  ///
  /// In en, this message translates to:
  /// **'Cunning'**
  String get statCunName;

  /// No description provided for @statCunDesc.
  ///
  /// In en, this message translates to:
  /// **'Your sharpest weapon for strategic deceit. Essential for manipulation.'**
  String get statCunDesc;

  /// No description provided for @statSigName.
  ///
  /// In en, this message translates to:
  /// **'Suspicion'**
  String get statSigName;

  /// No description provided for @statSigDesc.
  ///
  /// In en, this message translates to:
  /// **'The court\'s metric of distrust.'**
  String get statSigDesc;

  /// No description provided for @unknownCharacterDesc.
  ///
  /// In en, this message translates to:
  /// **'I still haven\'t contacted this person.'**
  String get unknownCharacterDesc;

  /// No description provided for @prologueTitle.
  ///
  /// In en, this message translates to:
  /// **'Prologue'**
  String get prologueTitle;

  /// No description provided for @prologueNarrative.
  ///
  /// In en, this message translates to:
  /// **'Twenty-two years. That is how long I have lived within the rigid structure my ancestors built, a system now ruled by my father, King Roderick.\nTo my brother, Baldric, this kingdom is a birthright to be inherited and guarded. To my father, it is a chessboard. And today, I found out exactly which square I am supposed to occupy.\nA tactical marriage. An alliance sealed with my blood and bounded by a ring, designed to pacify the northern lords.\n\nThey think my education was a tool to make me a witty ornament for some lord\'s table. They do not realize that knowing how the clockwork functions only makes you realize how easily it can be crushed.\nI still remember the words of Lord Theron, my grandfather\'s brother, before the shadows claimed him when I was sixteen. Unlike the rest of my family, he believed that people were meant to choose their own paths, not have them chosen by kings, priests, and ancient traditions.\n\n\"Nothing is truly true, Valeria. They want us to wear our chains with pride. Not to question. Not to think. Only to obey, to live, and to die for their vision of peace.\nBow to no one, Valeria. Forge your own path, and let others forge theirs.\"\n\nThe court called him a madman. My father called him a threat. I called him the only man who dared to speak the truth.'**
  String get prologueNarrative;

  /// No description provided for @prologueChoiceBegin.
  ///
  /// In en, this message translates to:
  /// **'Begin the Journey'**
  String get prologueChoiceBegin;

  /// No description provided for @charCaptainName.
  ///
  /// In en, this message translates to:
  /// **'Captain of the Guard'**
  String get charCaptainName;

  /// No description provided for @charCaptainDesc.
  ///
  /// In en, this message translates to:
  /// **'A young captain of humble origins who earned his place through merit rather than blood. Honest, capable, and frustratingly difficult to understand, he is one of the few people at court who never seems impressed by royalty.'**
  String get charCaptainDesc;

  /// No description provided for @charBlacksmithName.
  ///
  /// In en, this message translates to:
  /// **'Blacksmith\'s Son'**
  String get charBlacksmithName;

  /// No description provided for @charBlacksmithDesc.
  ///
  /// In en, this message translates to:
  /// **'A revolutionary hiding in plain sight at the city furnaces. His hammer strikes for a different kind of justice.'**
  String get charBlacksmithDesc;

  /// No description provided for @charDoctorName.
  ///
  /// In en, this message translates to:
  /// **'Royal Doctor'**
  String get charDoctorName;

  /// No description provided for @charDoctorDesc.
  ///
  /// In en, this message translates to:
  /// **'The Emperor\'s personal physician. Beneath his healing elixirs lies an alchemical laboratory dedicated to a higher cause.'**
  String get charDoctorDesc;

  /// No description provided for @menuSupportDevs.
  ///
  /// In en, this message translates to:
  /// **'Support Developers'**
  String get menuSupportDevs;

  /// No description provided for @menuSupportDesc.
  ///
  /// In en, this message translates to:
  /// **'Hello! \n\nWe are two hobby developers who invest our free time into developing Scripta. The game is completely free, but if you want to support us and help us pay for servers (or at least coffee while coding late into the night), you can do so by watching a short ad.\n\nYour support means the world to us!'**
  String get menuSupportDesc;

  /// No description provided for @menuSupportTitle.
  ///
  /// In en, this message translates to:
  /// **'Support Us!'**
  String get menuSupportTitle;

  /// No description provided for @menuSupportLater.
  ///
  /// In en, this message translates to:
  /// **'Maybe later'**
  String get menuSupportLater;

  /// No description provided for @menuSupportWatchAd.
  ///
  /// In en, this message translates to:
  /// **'Watch Ad'**
  String get menuSupportWatchAd;

  /// No description provided for @menuSupportLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading Ad...'**
  String get menuSupportLoading;

  /// No description provided for @sceneSixSecondBearEncounterOutput.
  ///
  /// In en, this message translates to:
  /// **'You return from the cave with someone else\'s iron on you and someone else\'s sign cold in your pocket.\n\nThe forest lets you go ten steps.\n\nThen it stops.\n\nThe birds fell silent in the same order as the first time. First the far ones. Then the closer ones. Then the leaves, as if they too know not to move.\n\nThe bear comes out of the reed without haste.\n\nOld, broad, without one ear. The mud on his muzzle dried into a dark mask. His look is not angry. That\'s worse. He looks at you like a thing that should have understood the limit once before.\n\nThis time there is no standing between you and the cave.\n\nIt stands between you and the return.'**
  String get sceneSixSecondBearEncounterOutput;

  /// No description provided for @sceneSixChoiceKillBear.
  ///
  /// In en, this message translates to:
  /// **'Attempt to kill the bear'**
  String get sceneSixChoiceKillBear;

  /// No description provided for @sceneSixKillBearSuccessOutput.
  ///
  /// In en, this message translates to:
  /// **'You don\'t think you\'re stronger than him.\n\nThat would be death.\n\nYou just think that this one day you\'re less broken than you should be.\n\nThe potion still keeps the world peaceful. A bandage keeps the hip closed. The armor from the cave reeks of damp and old blood, but takes the first hit instead of your skin. The short sword in the right hand is not pretty. The knife on the left is not fair. Nothing here calls for honesty.\n\nThe bear rushes.\n\nYou don\'t welcome him like a warrior. You welcome him like a man who has already learned that doors don\'t break where they are hardest.\n\nThe first blow brings you to your knees. The armor is dented. For a moment, your ribs forget how they spread. But you don\'t crack.\n\nWhen it rises above you, you see the old wound under the neck, the place where the hair no longer grows. You don\'t hit hard there.\n\nYou hit it right there.\n\nThe sword goes in short, too shallow. The knife finishes what the sword could not.\n\nThe bear roared so that the forest became only that sound for a moment. A paw goes past your face and cuts into the rock behind you. Don\'t miss it completely the second time. Blood filled your mouth.\n\nBut you stay inside, under him, where his power has no room.\n\nWhen it collapses, the earth moves.\n\nYou lie next to him for a long time.\n\nNot because you won.\n\nBut because the body is trying to decide whether it can survive the victory.\n\nWhen you finally get up, the forest starts breathing again.'**
  String get sceneSixKillBearSuccessOutput;

  /// No description provided for @sceneSixKillBearFailInjuredOutput.
  ///
  /// In en, this message translates to:
  /// **'You act as if courage is the same as strength.\n\nThe bear teaches you the difference before you get to the second step.\n\nThe first shot doesn\'t seem fast. It just happens all of a sudden. Armor, if you have it, doesn\'t get to become a wall. A knife, if you hold it, does not become a threat. The body, which was already losing blood, was already breaking, was already being patched up by force, finally encountered something that does not negotiate.\n\nYou fly through wet bushes and hit a root. The world is out of your lungs.\n\nThe bear doesn\'t have to eat you.\n\nIt\'s enough to leave you like this.\n\nYou hear him leave, heavy and indifferent. Only then do you realize you\'re still breathing.\n\nThat is not mercy.\n\nThat\'s an insult.'**
  String get sceneSixKillBearFailInjuredOutput;

  /// No description provided for @sceneSixKillBearDeathOutput.
  ///
  /// In en, this message translates to:
  /// **'The decision lasts longer than the fight.\n\nThe bear reaches you like a tree falling.\n\nThere is a moment in which you still believe that you will find an angle, a weakness, a miracle. Then a paw opens your shoulder and all those thoughts become someone else\'s.\n\nA stone.\n\nLeaves.\n\nWarm blood in cold mud.\n\nThe last thing you hear is not a roar.\n\nJust a forest that goes on without you.'**
  String get sceneSixKillBearDeathOutput;

  /// No description provided for @sceneSixUseArmorAsBaitOutput.
  ///
  /// In en, this message translates to:
  /// **'You remove the ugly armor from the cave slowly, without sudden movements.\n\nEvery belt you release sounds too loud.\n\nYou throw it aside, into the reeds where the mud still holds traces of animal fat and old smoke from the cave. Metal hits stone. The bear\'s head turned.\n\nNot because it tricked him.\n\nBut because it gave him a reason not to choose you right now.\n\nYou retreat while smelling someone else\'s iron, someone else\'s blood, someone else\'s mark. When you run, you only run when you know that the forest can hear you again.'**
  String get sceneSixUseArmorAsBaitOutput;

  /// No description provided for @sceneSevenBandAmbushOutput.
  ///
  /// In en, this message translates to:
  /// **'They don\'t call you out.\n\nThat would be fairer than you deserve.\n\nYou just notice that the pub behind you has quieted down by one table. The door closes. The mud behind the building drowns out the sound of footsteps until there are three of them.\n\nMali Radojica is standing in front of you. Cabbage on the left. Radan on the right, close enough that he doesn\'t have to run.\n\n\"The road is narrow,\" says Mali Radojica. \"Remember? I told you.\"\n\nKele smiled and showed her palm.\n\n\"Give it a rattle. Then we\'ll talk about how brave you are.\"'**
  String get sceneSevenBandAmbushOutput;

  /// No description provided for @sceneSevenTalkDownBandOutput.
  ///
  /// In en, this message translates to:
  /// **'\"If this was only about my purse, Kele would have lifted it while I was drinking. You brought me outside because you want to know what I know.\"\n\nMali Radojica\'s eyes narrow.\n\nYou keep talking before Kele can enjoy the silence.\n\n\"A missing girl. Marked bottles. A dead man whose knife is walking around on my belt. Rob me and you learn nothing. Let me walk and maybe I become useful.\"\n\nRadan shifts his weight. Kele looks to Mali Radojica for permission to be stupid.\n\nMali Radojica does not give it.\n\n\"One more question about the girl,\" he says, \"and usefulness ends.\"\n\nThey let you pass because you have not frightened them. You have made yourself briefly more valuable unbroken.'**
  String get sceneSevenTalkDownBandOutput;

  /// No description provided for @sceneSevenLetBandSearchYouOutput.
  ///
  /// In en, this message translates to:
  /// **'You raise your hands.\n\nKele enjoys it more than he should. His fingers go through your pockets, your belt, your shirt. He takes the money if he has it. He touched the strange key and immediately let go, as if bitten by metal.\n\n\"What is this?\"\n\n\"You don\'t know,\" Mali Radojica says quietly.\n\nKele listens to him. You remember that.\n\nThen he finds a knife.\n\nHis smile disappears.\n\nNot slowly.\n\nSuddenly.\n\n\"Mali Radojica.\"\n\nMali Radojica took it from his hand. He turned it toward the light from the back window of the inn. He ran his thumb over the scratch on the handle: three notches, then one shallower below them.\n\n\"Where did you find this?\" asks.\n\nRadan took a step closer.\n\nKele no longer looks like a man who wants to rob you.\n\nHe looks like a man who just found a grave.'**
  String get sceneSevenLetBandSearchYouOutput;

  /// No description provided for @sceneSevenKnifeTruthOutput.
  ///
  /// In en, this message translates to:
  /// **'\"I found it with a dead man.\"\n\nKele hits you before Mali Radojica can raise his hand.\n\nNot strong enough to knock you down. Enough to fill your mouth with the taste of iron.\n\n\"The name,\" says Mali Radojica.\n\nYou don\'t know him.\n\nAnd that is the worst possible answer.\n\nIf you have half a ring, take it out slowly.\n\n\"He had this.\"\n\nMali Radojica\'s face didn\'t change, but his fingers tightened around the knife.\n\n\"M.\"\n\nKale spits in the mud.\n\n\"Milicia.\"\n\nThat\'s how the name first got a body.'**
  String get sceneSevenKnifeTruthOutput;

  /// No description provided for @sceneSevenShowLetterToBandOutput.
  ///
  /// In en, this message translates to:
  /// **'You take out the letter.\n\n\"This was at his place.\"\n\nKele reaches out, but Mali Radojica rips it away from him before he crumples it. He reads slowly. His lips move at words that are not for road people.\n\nDon\'t come if you were fine.\n\n\"Fool,\" says Kele. His voice breaks halfway through. \"I told him not to go after her.\"\n\nMali Radojica folded the letter more carefully than you expected.\n\n\"If you killed him, you die tonight.\"\n\n\"If I had killed him, I wouldn\'t have given you this.\"\n\nThat\'s not proof.\n\nBut the doubt is strong enough to put the knife away.'**
  String get sceneSevenShowLetterToBandOutput;

  /// No description provided for @sceneSevenLieBoughtKnifeOutput.
  ///
  /// In en, this message translates to:
  /// **'\"I bought it.\"\n\nKele laughed.\n\n\"From whom?\"\n\nThere should be a name there.\n\nIt doesn\'t exist.\n\nMali Radojica watches you unblinkingly.\n\n\"Miliša didn\'t sell knives. He sold other people\'s keys, false stories and himself when he got bored. Never a knife.\"\n\nA lie stays between you like spilled oil.\n\nOne spark will be enough.'**
  String get sceneSevenLieBoughtKnifeOutput;

  /// No description provided for @sceneSevenClaimKilledFriendOutput.
  ///
  /// In en, this message translates to:
  /// **'\"I killed him.\"\n\nThat\'s not the answer.\n\nIt is a stone thrown into a well.\n\nKele goes first. Mali Radojica didn\'t stop him. Radan closed the space. Three do not attack as a guard. There is no duty in them. Just a habit.\n\nIf you wanted to see if they were afraid of you, you got an answer.\n\nNot enough.'**
  String get sceneSevenClaimKilledFriendOutput;

  /// No description provided for @sceneSevenShowStrangeKeyToBandOutput.
  ///
  /// In en, this message translates to:
  /// **'You don\'t take out the knife.\n\nYou take out the dark key.\n\nIt looks silly for a moment. The key is not a weapon.\n\nThen Mali Radojica sees a sign.\n\nHe does not recognize him as a man who knows. He recognizes it as a dog that senses an old trap under the leaves.\n\n\"Put it away,\" he says.\n\nKele laughed, then stopped when she saw Mali Radojica\'s face.\n\n\"What is it?\"\n\nMali Radojica doesn\'t answer him.\n\nHe says to you:\n\n\"Some debts are not paid to people who wear such things.\"'**
  String get sceneSevenShowStrangeKeyToBandOutput;

  /// No description provided for @sceneSevenBandKillsYouOutput.
  ///
  /// In en, this message translates to:
  /// **'You try to find a sentence that will keep you alive.\n\nYou find only air.\n\nMali Radojica sighed, almost disappointed.\n\n\"You see,\" Keleu says, \"that\'s why you ask first, then you cut. Sometimes people really don\'t have anything useful.\"\n\nRadan grabs your shoulder.\n\nYou can\'t see the knife.\n\nYou just feel the world suddenly shrinking to a warm place under your ribs.\n\nThe inn is close. The light is near.\n\nNobody comes out.'**
  String get sceneSevenBandKillsYouOutput;

  /// No description provided for @sceneSevenStealBandBobbyPinOutput.
  ///
  /// In en, this message translates to:
  /// **'Kele talks with her hands.\n\nThat is his weakness.\n\nEvery time he smiles, his coat opens up enough to see the inside seam. There, in a narrow strip of leather, is a thin piece of metal bent at a familiar angle.\n\nNot the same as yours.\n\nBetter.\n\nYou wait for him to throw a coin on the counter. Everyone looks where it falls.\n\nYour hand goes where no one is looking.\n\nThe package slides out of the tape like a bone from a boiled fish.\n\nKele continued to laugh for three more breaths.\n\nThen it stops.\n\nHe doesn\'t know why.\n\nYou know.'**
  String get sceneSevenStealBandBobbyPinOutput;

  /// No description provided for @sceneSevenWinBobbyPinGamblingOutput.
  ///
  /// In en, this message translates to:
  /// **'Kele doesn\'t have enough silver to pay off the bet.\n\nSo throw something else.\n\nA thin pack, scratched at the top, wrapped in a dirty strip of leather.\n\n\"It\'s worth more than money if you\'re locked up where you shouldn\'t be,\" he says.\n\nMali Radojica looked at him like he hated him for saying that out loud.\n\nYou throw.\n\nThe dice stop.\n\nThis time the room is not deceiving you.'**
  String get sceneSevenWinBobbyPinGamblingOutput;

  /// No description provided for @sceneSevenAskJanaLastSeenOutput.
  ///
  /// In en, this message translates to:
  /// **'\"When did you last see her?\" Jana answers too quickly. \"Behind the stable, near dusk. She wore a blue ribbon.\" She looks toward the bar. \"Children give strange names to what frightens them.\"'**
  String get sceneSevenAskJanaLastSeenOutput;

  /// No description provided for @sceneSevenAskJanaHiddenTruthOutput.
  ///
  /// In en, this message translates to:
  /// **'\"What have you not told me?\" Jana is silent. \"She saw the bottles: church wax, the mark of clean water, and something inside that they moved at night. Mila knows a lie when adults hurry to hide it.\"'**
  String get sceneSevenAskJanaHiddenTruthOutput;

  /// No description provided for @sceneSevenTalkToTavernkeeperHelpedOutput.
  ///
  /// In en, this message translates to:
  /// **'The tavernkeeper wipes the same patch of bar three times. Beneath her cloth is a map: stable, charcoal shed, well, side gate.\n\n\"The shed locks from outside. Kele carries a pick. Mali Radojica carries a key. Radan carries enough flesh that you may need neither if you drop him first.\"\n\nShe glances toward a crack below the counter.\n\n\"And if you think this ends with one child, you are still kinder than this room deserves. I keep a ledger because men like Mali Radojica always leave numbers before they leave bodies. Names, rooms, carts, debts. Enough to show there is a road behind them, not just three drunks at a bar.\"'**
  String get sceneSevenTalkToTavernkeeperHelpedOutput;

  /// No description provided for @sceneSevenTavernkeeperBiggerQuestIntroOutput.
  ///
  /// In en, this message translates to:
  /// **'\"The child is one,\" the tavernkeeper says. \"Not a small thing - just not the first.\" The tavernkeeper pulls a thin ledger from a crack beneath the counter: names, debts, rooms paid for people who never slept in them, carts that left without cargo. \"Rescue the girl and Mali Radojica calls it a misunderstanding. Take this ledger and the marked bottles too, and he must run or kill in front of witnesses. That is when men like him make mistakes.\"'**
  String get sceneSevenTavernkeeperBiggerQuestIntroOutput;

  /// No description provided for @sceneSevenInspectBlueRibbonOutput.
  ///
  /// In en, this message translates to:
  /// **'The blue ribbon is caught on a nail too high for a child to have left by accident. Someone took it from her hair and left it where a desperate mother might find it in the mud.'**
  String get sceneSevenInspectBlueRibbonOutput;

  /// No description provided for @sceneSevenInspectPipeAshOutput.
  ///
  /// In en, this message translates to:
  /// **'The ash is too fine and grey for the hearth: cheap pipe tobacco mixed with something sweet. Kele\'s sleeve carries the same smell.'**
  String get sceneSevenInspectPipeAshOutput;

  /// No description provided for @sceneSevenInspectCartTracksOutput.
  ///
  /// In en, this message translates to:
  /// **'The ruts are not deep enough for a full load. The cart arrived heavy and left lighter - or arrived empty and carried away something small. A child, perhaps. Or a crate of bottles.'**
  String get sceneSevenInspectCartTracksOutput;

  /// No description provided for @sceneSevenSearchStableOutput.
  ///
  /// In en, this message translates to:
  /// **'Behind a broken saddle are three shallow scratches. Beneath them, one crooked word has been pressed into the wood: MOTHER. The letters are crooked. But they are alive.'**
  String get sceneSevenSearchStableOutput;

  /// No description provided for @sceneSevenUnlockCoalShedWithBobbyPinOutput.
  ///
  /// In en, this message translates to:
  /// **'The pick enters the lock like a needle into an old wound. Someone changed this lock recently - not to guard coal. Coal does not run. The third pin yields with a quiet click. Behind the door, someone holds their breath.'**
  String get sceneSevenUnlockCoalShedWithBobbyPinOutput;

  /// No description provided for @sceneSevenUnlockCoalShedWithTavernKeyOutput.
  ///
  /// In en, this message translates to:
  /// **'The tavernkeeper\'s key does not turn smoothly. The lock is not hers, but the old door remembers old authority. With enough pressure, it catches and opens what it was never meant to open.'**
  String get sceneSevenUnlockCoalShedWithTavernKeyOutput;

  /// No description provided for @sceneSevenForceCoalShedDoorOutput.
  ///
  /// In en, this message translates to:
  /// **'You put your shoulder to the door. The dry wood will give, but everyone in the tavern will hear it.'**
  String get sceneSevenForceCoalShedDoorOutput;

  /// No description provided for @sceneSevenFindMilaExtendedOutput.
  ///
  /// In en, this message translates to:
  /// **'Mila sits behind the coal sacks, bound with rope too large for her wrists but tight enough to redden the skin. She does not cry. Children stop crying when they learn sound cannot change adults. When she sees you, she asks only: \"Does Mama know I did not run away?\"'**
  String get sceneSevenFindMilaExtendedOutput;

  /// No description provided for @sceneSevenAskMilaWhatSheSawOutput.
  ///
  /// In en, this message translates to:
  /// **'\"What did you see?\" Mila looks toward the door, then whispers: \"Blessing bottles. But priests were not carrying them. One man had clean boots.\" The words stay with you. Somehow memory knows their order better than you.'**
  String get sceneSevenAskMilaWhatSheSawOutput;

  /// No description provided for @sceneSevenRescueMilaFightExtendedOutput.
  ///
  /// In en, this message translates to:
  /// **'You don\'t wait for the door to open all the way.\n\nKele entered first, with a smile ready. His smile disappears as his forehead hits the edge of the shelf.\n\nRadan comes second. There is no nice solution for him. Just ugly fast enough. Hit the sacks, the coal explodes into a black cloud, Mila disappears behind the cough and dust.\n\n\"Down!\" you shout.\n\nThis time the child obeys before he understands.\n\nMali Radojica stays at the door.\n\nOf course the leader remains where it can be decided whether the fight is worth losing.\n\n\"Because of someone else\'s child?\" asks.\n\nYou don\'t answer.\n\nThat\'s the answer that offends him the most.'**
  String get sceneSevenRescueMilaFightExtendedOutput;

  /// No description provided for @sceneSevenRescueMilaStealthOutput.
  ///
  /// In en, this message translates to:
  /// **'The door swung open without a sound big enough to be an event.\n\nMila sees you and immediately puts both hands over her mouth.\n\nSmart kid.\n\nYou cut the rope slowly, fiber by fiber, so that it does not break suddenly. Outside, Kele tells a story about a man who sold himself boots. Everyone laughs.\n\nThat laugh covers you.\n\nYou lead Mila behind the wood, under the window, through the passage that the innkeeper showed you with her finger on the bar.\n\nIt\'s only when the inn closes the door behind you that Mila begins to tremble.'**
  String get sceneSevenRescueMilaStealthOutput;

  /// No description provided for @sceneSevenRescueMilaDeceptionOutput.
  ///
  /// In en, this message translates to:
  /// **'\"The buyer has arrived,\" you say.\n\nMali Radojica looks at you long enough for you to understand he will kill you if you blink wrong.\n\n\"Which buyer?\"\n\n\"Clean boots. Standing stone. He said he will not pay for goods touched by drunk hands.\"\n\nKele curses.\n\nRadan looks at his boots as if they have just accused him.\n\nMali Radojica does not quite believe it.\n\nBut enough people in the room know enough pieces of the story for the lie to gain legs.\n\n\"Where?\"\n\nYou point to the wrong exit.\n\nWhen they go to check, you have less than a minute.\n\nYou cut Mila loose and whisper before she can run: \"Do not go to the hearth. Tell Jana the tavern is lost. She has to take you and flee.\"'**
  String get sceneSevenRescueMilaDeceptionOutput;

  /// No description provided for @sceneSevenPayBandForMilaOutput.
  ///
  /// In en, this message translates to:
  /// **'\"Name the price,\" you say.\n\nMali Radojica names too much on purpose.\n\nSo you empty yourself of everything that made the road feel survivable: the small coins, the thin ring, the strange coin with no king\'s face, the rusted sword, the ugly armor dragged out of the cave like a bad omen.\n\nKele laughs until he realizes Mali Radojica is counting.\n\n\"All that for one child?\"\n\n\"All that for one witness you no longer have to feed, hide, or sell before dawn,\" you say.\n\nMali Radojica studies the pile, then Mila.\n\n\"Take her. If she speaks, I collect twice.\"\n\nYou cut the rope with hands that feel suddenly light and useless.'**
  String get sceneSevenPayBandForMilaOutput;

  /// No description provided for @sceneSevenSellMilaToBandOutput.
  ///
  /// In en, this message translates to:
  /// **'\"The child is a problem,\" you say. \"A witness who can still become a corpse.\"\n\nMila stops breathing for one small second.\n\nMali Radojica looks at you as if he has finally found the door inside your face.\n\n\"Are you threatening us or offering?\"\n\n\"Both. Pay me, and she stays useful to you. Refuse, and nobody owns what she saw.\"\n\nKele\'s smile fades. Even he understands the shape of that sentence.\n\nMali Radojica pays because men like him prefer buying a sin to sharing control of it.\n\nWhen Jana later asks whether you found her daughter, you say the tracks ended in rain.'**
  String get sceneSevenSellMilaToBandOutput;

  /// No description provided for @sceneSevenBandQuestIntroOutput.
  ///
  /// In en, this message translates to:
  /// **'Mali Radojica does not celebrate when he realizes you will help the child.\n\nThat makes him more dangerous.\n\nPeople who enjoy evil often make mistakes out of excitement. Mali Radojica just counts.\n\n\"Good,\" he says. \"Then maybe you are not sentimental. Maybe you only want to know who pays better.\"\n\nKele hands you a cup.\n\n\"We have work.\"\n\nRadan closes the tavern door with his shoulder.\n\nNot suddenly.\n\nJust enough to let you know the choice has already become smaller.\n\nMali Radojica continues:\n\n\"The girl saw the load. The tavernkeeper has a ledger. Jana has a mouth. You have the face of a man who came out of a village where people no longer check graves.\"\n\nHe leans closer.\n\n\"Faces like that get paid.\"'**
  String get sceneSevenBandQuestIntroOutput;

  /// No description provided for @sceneSevenBandQuestCommitOutput.
  ///
  /// In en, this message translates to:
  /// **'\"What do I get?\"\n\nMali Radojica smiles for the first time since you\'ve known him.\n\n\"There. That\'s a grown man\'s question.\"\n\nHe took out a small leather roll: two silver coins, a paklc, a piece of wax with a church seal, and a wooden token with a road sign engraved on it.\n\n\"Money for now. Tools for tonight. And a sign that our men don\'t skin you before they ask who you are.\"\n\nKele raised his glass.\n\n\"For a new friend.\"\n\nThe innkeeper at the other end of the room turned her head.\n\nYou can\'t see her face.\n\nMaybe it\'s better.'**
  String get sceneSevenBandQuestCommitOutput;

  /// No description provided for @sceneSevenBandQuestDoubleAgentOutput.
  ///
  /// In en, this message translates to:
  /// **'You take the glass.\n\nYou don\'t drink right away.\n\nMali Radojica notices this but says nothing.\n\n\"Good,\" you say. \"Show me the load.\"\n\nKele laughed. Radan lost interest. Mali Radojica stays on you for another moment.\n\nMaybe he knows.\n\nMaybe he\'s just been living with traitors long enough that every face looks like a future problem.\n\nBut the door opened.\n\nAnd behind the door is the road to Mila.'**
  String get sceneSevenBandQuestDoubleAgentOutput;

  /// No description provided for @sceneSevenDoubleAgentRescueMilaOutput.
  ///
  /// In en, this message translates to:
  /// **'They bring you to Mila because they think you are already bought.\n\nThat is the only reason this works.\n\nMali Radojica turns to check the crates. Kele watches your hands, not the child. Radan blocks the door because blocking doors is the part of thinking he understands.\n\nYou make the betrayal look like obedience: lift one marked bottle, let it slip, and when Kele curses at the spill you cut Mila\'s rope behind the sack line.\n\n\"Side gate,\" you whisper. \"No hearth. No front room. Run when I move.\"\n\nThen you move.\n\nNot heroically. Not cleanly. Just early enough that their plan becomes one breath slower than yours.'**
  String get sceneSevenDoubleAgentRescueMilaOutput;

  /// No description provided for @sceneSevenRobEveryoneOutput.
  ///
  /// In en, this message translates to:
  /// **'In chaos, it is easiest to be a principled person.\n\nThe second easiest choice is to be faster than everyone else.\n\nYou take the gang roll. You take the innkeeper\'s book. From the coal mine you take what rattles and what opens locks.\n\nYou leave Mila where she is still breathing.\n\nYou leave Jana where she still believes that someone can return.\n\nMali Radojica will think he\'s been betrayed by the innkeeper. The innkeeper will think that Jana has spoken. Jana will only know that the door did not open.\n\nAs you take the last road, you realize that your bag is heavier.\n\nAnd you are lighter.\n\nIt is a sign that you lost something that had no weight.'**
  String get sceneSevenRobEveryoneOutput;

  /// No description provided for @sceneSevenHandMilaToBuyerOutput.
  ///
  /// In en, this message translates to:
  /// **'The customer does not look like a monster.\n\nThat\'s the worst.\n\nHis boots are clean. Nails neat. The coat is dry even though the rain is still falling on the roof of the coal mine. When he looks at Mila, he doesn\'t look at the child.\n\nHe looks at a problem that changes hands.\n\nMali Radojica received the money.\n\nKele doesn\'t talk.\n\nRadan holds the door.\n\nMila only looks at you once.\n\nDon\'t beg.\n\nShe had already learned that requests ask for people, and there aren\'t enough of them in this room.\n\nCustomer says:\n\n\"Smart. Witnesses are expensive while they live.\"\n\nThen you realize that you will never know if it was a compliment or a threat.'**
  String get sceneSevenHandMilaToBuyerOutput;

  /// No description provided for @sceneSevenTavernkeeperAfterHumiliationOutput.
  ///
  /// In en, this message translates to:
  /// **'The innkeeper only looks at you when the men are far enough away that they can pretend they weren\'t listening.\n\n\"Do you need a room?\" asks.\n\nHer voice is flat.\n\n\"Information.\"\n\n\"Then you\'ve already paid the wrong people.\"\n\nHe turns to leave, then stops.\n\n\"But maybe that\'s why you\'re useful.\"\n\nHe looked at Jana in the red scarf, then at the back door.\n\n\"Her child saw something. The gang wants him gone. I want to know what he saw before they sell him, bury him, or bring him back scared enough to keep quiet.\"\n\n\"Why should I help you?\"\n\n\"I wouldn\'t.\"\n\nHer eyes finally returned to yours.\n\n\"You would help yourself to find out why people with church wax pay street dogs.\"'**
  String get sceneSevenTavernkeeperAfterHumiliationOutput;

  /// No description provided for @sceneSevenDemandIntimatePaymentExpandedOutput.
  ///
  /// In en, this message translates to:
  /// **'You leave the silver between you.\n\n\"More than money.\"\n\nJana stiffens.\n\nShe is not surprised.\n\nThat is worse.\n\nSurprise would mean the world had not yet managed to teach her every way in which help becomes a debt. Instead, she merely lowers her gaze to Mila, asleep and curled beside the hearth, one hand clutching Jana\'s shawl like a rope leading back from a nightmare.\n\n\"When she is sleeping more deeply,\" Jana says.\n\nThere is no invitation in it.\n\nOnly an inner door closing.\n\nLater, the room above the tavern smells of smoke, wet wool, and cheap soap. The candle burns low, making the shadows move across the walls like people who do not wish to be seen. Jana removes the red shawl last, not because she needs it, but because it is the only part of her that still resembles a choice.\n\nShe does not say much.\n\nNeither do you.\n\nThere are moments when the body tries to speak louder than conscience. Warmth, closeness, breath breaking against a neck, fingers seeking purchase in something that is not tenderness. All of it is real, and that is precisely why it cannot become comfort.\n\nTenderness does not come. Not in any way that might save something. There is only a rhythm, faster and harsher, as if both of you were trying to escape your own skin and finding only someone else\'s.\n\nThen, at the moment when the body tries to drown thought, you see the mark.\n\nHigh on her hip, half hidden by an old scar and the edge of the cloth: a circle cut by a thin line.\n\nIt is not decoration.\n\nIt is not an accident.\n\nThe world sharpens so suddenly that your stomach turns.\n\nPhysical sensation and psychic shock collide in the same millisecond. Your body seizes in a brutal spasm, but your mind does not follow it. Your mind remains nailed to the mark.\n\nAt the exact moment when the breached dam of forgetting breaks and cold memories begin to force themselves into your consciousness, your body answers with a breach of its own - blind, animal, humiliatingly alive.\n\nTwo eruptions in the same breath: while the dreadful oath of your order echoes through your head, you empty yourself convulsively into her flesh, stretched between absolute terror and raw ecstasy.\n\nThe flashback does not arrive as an image.\n\nIt arrives as a command.\n\nThe red shawl on the floor.\n\nAsh in a shallow bowl.\n\nA woman\'s voice, younger than Jana\'s but carrying the same weariness in its bones:\n\n\"Do not answer when it whispers.\"\n\nYour hand draws the divided circle in the ash. Not like someone learning the sign. Like someone repeating it for the thousandth time.\n\nAnother hand - not yours, or perhaps it is - closes your fist over the ash.\n\n\"If you remember too soon, they will take you back.\"\n\nThen the memory breaks.\n\nThe room returns.\n\nJana watches you without asking. That is the worst of it. Not because she fails to see that you have changed, but because she has learned that men often bring their ghosts into her bed and leave them beside her in silence.\n\nAfterward, clarity comes cold.\n\nNot as guilt. Guilt is too human.\n\nThis is an emptiness in which you suddenly see the order of things: the mark on the key, the mark on the cloth by the cave, the mark on her skin. Someone did not merely pass through these places. Someone marked them with people.\n\nAnd you may have been one of them.\n\nJana pulls the shawl back over her shoulder.\n\n\"I have seen that expression before,\" she says.\n\n\"Where?\"\n\n\"On people who realize this is not the first time they have done something they hate.\"'**
  String get sceneSevenDemandIntimatePaymentExpandedOutput;

  /// No description provided for @sceneSevenDemandIntimatePaymentHideoutOutput.
  ///
  /// In en, this message translates to:
  /// **'The hiding place makes every sound smaller.\n\nMila sleeps behind a stack of barrel hoops with Jana\'s shawl under her cheek. The silver waits on the crate between you.\n\n\"More than money,\" you say.\n\nJana looks toward the trapdoor first, then toward her daughter, as if measuring which danger can still be survived.\n\n\"Not here,\" she says. \"Not where she can wake and learn another price.\"\n\nThere is a curtained recess beyond the old press. No bed. Only blankets, dust, and the low scrape of rain above the burned shed.\n\nNothing about it feels like victory. When it is over, Jana lies still until your breathing changes, then touches the mark high on her hip as if she knew your eyes would find it.\n\nA circle cut by a line.\n\nThe flashback opens in the dark under the road, softer in shape and worse in meaning: red shawl, ash in a shallow bowl, a voice warning you not to answer when it whispers.\n\nJana does not ask what you remembered.\n\nIn this place, debts are settled quietly because noise is how the road finds people.'**
  String get sceneSevenDemandIntimatePaymentHideoutOutput;

  /// No description provided for @sceneSevenJanaConsensualIntimacyOutput.
  ///
  /// In en, this message translates to:
  /// **'You are not asking for anything.\n\nThat\'s why Jana later finds you while the inn is sleeping.\n\n\"I can\'t sleep,\" he says.\n\n\"Me neither.\"\n\n\"I didn\'t ask for help.\"\n\n\"I know.\"\n\nHe stands at the door long enough for you both to change the meaning of the moment. When he comes in, he doesn\'t close the door right away. She only does that when she sees that you\'re not moving towards her like a man who thinks he\'s owed something.\n\nThe closeness that comes after is not pure.\n\nNothing is clean tonight.\n\nBut it\'s not a calculation. It\'s not a prize. Not the price for a child breathing under a blanket in the next room. These are two grown people who try for a short time not to be just what the world has done to them.\n\nLater, as the candle falls lower, you see a mark on her hip.\n\nA circle cut by a line.\n\nYour breath stops.\n\nJana felt it.\n\n\"You know him,\" he says.\n\nHe doesn\'t ask.\n\nThe flashback opens softer than last time, but deeper.\n\nRed scarf. Ashes. A voice that says whispers are not answered. Your hand draws a sign, then erases it before anyone enters.\n\nWhen you return to the room, Jana is sitting next to you and looking at the floor.\n\n\"I didn\'t choose him,\" she says.\n\n\"Who gave it to you?\"\n\n\"People who thought that the body remembers more easily than the tongue.\"'**
  String get sceneSevenJanaConsensualIntimacyOutput;

  /// No description provided for @sceneSevenJanaConsensualHideoutOutput.
  ///
  /// In en, this message translates to:
  /// **'You ask for nothing.\n\nThat is why Jana finds you later in the far corner of the cellar, after Mila has finally stopped jerking awake at every footstep overhead.\n\n\"I cannot sleep,\" Jana says.\n\n\"Neither can I.\"\n\nThe hiding place has no room for pretending this is clean. It only has enough room for honesty, if both of you keep your voices low.\n\nWhen she comes closer, it is not payment. Not gratitude. Not safety. It is two people borrowing warmth in a place built for running.\n\nLater, under the low beams, you see the mark on her hip.\n\nA circle cut by a line.\n\nJana feels you stop.\n\n\"You know it,\" she says.\n\nThe memory opens with the smell of ash and wet wool. A red shawl on a floor. A hand closing yours around the sign before you can erase it.\n\nWhen you return to yourself, Jana is still beside you.\n\n\"People hide in cellars,\" she says. \"Marks hide under skin. Neither means they are gone.\"'**
  String get sceneSevenJanaConsensualHideoutOutput;

  /// No description provided for @sceneSevenBestMilaEndingOutput.
  ///
  /// In en, this message translates to:
  /// **'Mila falls asleep with her face in Jana\'s lap.\n\nJana does not sleep.\n\nThe innkeeper put a bowl of soup down on the table without a word, then another in front of you. It\'s the first thing in this inn that no one has charged you for.\n\n\"Mali Radojica won\'t forget,\" she says.\n\n\"Me neither.\"\n\n\"Good. Then you are alike in one useful thing.\"\n\nJana looked at the debt book, the blue ribbon and the breathing child.\n\n\"Now what?\"\n\nThe innkeeper locked the door.\n\n\"Now we are waiting for the people who think they own the road to realize that there is another side to the road.\"'**
  String get sceneSevenBestMilaEndingOutput;

  /// No description provided for @sceneSevenMilaSavedBandSurvivesOutput.
  ///
  /// In en, this message translates to:
  /// **'Mila is alive.\n\nThat\'s enough for Jana.\n\nNot enough for a room.\n\nMali Radojica is no longer at the bar. Kele\'s laughter faded from the inn. Radan\'s chair remained overturned, as a promise that someone would return to straighten it with someone else\'s head.\n\nThe innkeeper doesn\'t say you did the right thing.\n\nIt says:\n\n\"Lock the door when you sleep.\"\n\nIn a place like this, it\'s almost the same.'**
  String get sceneSevenMilaSavedBandSurvivesOutput;

  /// No description provided for @sceneSevenMilaReturnedCorruptRewardOutput.
  ///
  /// In en, this message translates to:
  /// **'Mila is sleeping.\n\nJana doesn\'t.\n\nThe money is still on the table, untouched. It seems small compared to what you asked for instead.\n\n\"People like to think that evil is recognized,\" says Jana quietly. \"Horns. Stench. Black eyes.\"\n\nHe looked at you.\n\n\"It would be easier if that were the case.\"\n\nYou don\'t answer.\n\nThere is no answer that doesn\'t ask you to be better than you were.'**
  String get sceneSevenMilaReturnedCorruptRewardOutput;

  /// No description provided for @sceneSevenBandEndingOutput.
  ///
  /// In en, this message translates to:
  /// **'The inn remains lit and small behind you.\n\nYou have money in your bag. In the sleeve paklc. Road token in pocket.\n\nBehind a wall, Jana learns what silence sounds like after the last hope.\n\nBehind the other, the innkeeper counts what is left of the place that was once hers.\n\nMali Radojica walks beside you like a man who doesn\'t hurry because he knows the road will wait.\n\n\"The first rule,\" he says. \"Don\'t carry someone else\'s guilt if you can sell it to someone.\"\n\nKele laughed.\n\nYou don\'t.\n\nStill.'**
  String get sceneSevenBandEndingOutput;

  /// No description provided for @sceneSixChoiceBackDownSecondBear.
  ///
  /// In en, this message translates to:
  /// **'Stand still and let it pass'**
  String get sceneSixChoiceBackDownSecondBear;

  /// No description provided for @sceneSixSecondBearBackDownOutput.
  ///
  /// In en, this message translates to:
  /// **'You do not reach for a weapon. The bear measures you, then passes close enough for you to feel its breath. The forest takes it back and leaves you alive.'**
  String get sceneSixSecondBearBackDownOutput;

  /// No description provided for @sceneSixChoiceUseArmorAsBait.
  ///
  /// In en, this message translates to:
  /// **'Use the armor as bait'**
  String get sceneSixChoiceUseArmorAsBait;

  /// No description provided for @sceneSevenChoiceTalkToBert.
  ///
  /// In en, this message translates to:
  /// **'Talk to Mali Radojica'**
  String get sceneSevenChoiceTalkToBert;

  /// No description provided for @sceneSevenTalkToBertOutput.
  ///
  /// In en, this message translates to:
  /// **'Mali Radojica speaks more quietly than the others. Kele laughs for him, while Radan guards the door. Nobody needs to explain who decides when a man disappears.'**
  String get sceneSevenTalkToBertOutput;

  /// No description provided for @sceneSevenChoiceAskBandAboutRoad.
  ///
  /// In en, this message translates to:
  /// **'Ask the band about the road'**
  String get sceneSevenChoiceAskBandAboutRoad;

  /// No description provided for @sceneSevenAskBandAboutRoadOutput.
  ///
  /// In en, this message translates to:
  /// **'Mali Radojica says the Valley road still exists, but omits who charges for it. Kele mentions the charcoal shed, then quickly returns to his cup. Even a half-truth is a clue.'**
  String get sceneSevenAskBandAboutRoadOutput;

  /// No description provided for @sceneSevenChoiceDrinkWithBand.
  ///
  /// In en, this message translates to:
  /// **'Drink with them'**
  String get sceneSevenChoiceDrinkWithBand;

  /// No description provided for @sceneSevenDrinkWithBandOutput.
  ///
  /// In en, this message translates to:
  /// **'Drink loosens Kele\'s tongue and his pockets. He talks about dice, locks, and a child who saw the wrong cart. Mali Radojica remembers how much you drink.'**
  String get sceneSevenDrinkWithBandOutput;

  /// No description provided for @sceneSevenChoiceAskBandAboutMila.
  ///
  /// In en, this message translates to:
  /// **'Ask the band directly about Mila'**
  String get sceneSevenChoiceAskBandAboutMila;

  /// No description provided for @sceneSevenAskBandAboutMilaDirectOutput.
  ///
  /// In en, this message translates to:
  /// **'Kele\'s smile remains too long. Mali Radojica says he knows no child, while Radan is already looking toward the back door. The question gave you an answer and made you a target.'**
  String get sceneSevenAskBandAboutMilaDirectOutput;

  /// No description provided for @sceneSevenChoiceTalkDownBand.
  ///
  /// In en, this message translates to:
  /// **'Talk them down'**
  String get sceneSevenChoiceTalkDownBand;

  /// No description provided for @sceneSevenChoiceLetBandSearch.
  ///
  /// In en, this message translates to:
  /// **'Let them search you'**
  String get sceneSevenChoiceLetBandSearch;

  /// No description provided for @sceneSevenChoiceHideKnife.
  ///
  /// In en, this message translates to:
  /// **'Hide the knife from them'**
  String get sceneSevenChoiceHideKnife;

  /// No description provided for @sceneSevenHideKnifeFromBandOutput.
  ///
  /// In en, this message translates to:
  /// **'You cover the hilt before Kele approaches. One step, one lie, and the right angle are enough to send his gaze elsewhere. The knife remains yours, and Milisa\'s name still has no body.'**
  String get sceneSevenHideKnifeFromBandOutput;

  /// No description provided for @sceneSevenChoiceKnifeTruth.
  ///
  /// In en, this message translates to:
  /// **'\"I found it on a dead man.\"'**
  String get sceneSevenChoiceKnifeTruth;

  /// No description provided for @sceneSevenChoiceShowLetter.
  ///
  /// In en, this message translates to:
  /// **'Show the love letter'**
  String get sceneSevenChoiceShowLetter;

  /// No description provided for @sceneSevenChoiceLieBoughtKnife.
  ///
  /// In en, this message translates to:
  /// **'Lie that you bought the knife'**
  String get sceneSevenChoiceLieBoughtKnife;

  /// No description provided for @sceneSevenChoiceClaimKilledFriend.
  ///
  /// In en, this message translates to:
  /// **'Say you killed him'**
  String get sceneSevenChoiceClaimKilledFriend;

  /// No description provided for @sceneSevenChoiceShowStrangeKey.
  ///
  /// In en, this message translates to:
  /// **'Show the dark key'**
  String get sceneSevenChoiceShowStrangeKey;

  /// No description provided for @sceneSevenChoiceStealBobbyPin.
  ///
  /// In en, this message translates to:
  /// **'Steal Kele\'s lockpick'**
  String get sceneSevenChoiceStealBobbyPin;

  /// No description provided for @sceneSevenChoiceGambleBobbyPin.
  ///
  /// In en, this message translates to:
  /// **'Win the lockpick at dice'**
  String get sceneSevenChoiceGambleBobbyPin;

  /// No description provided for @useRoadBobbyPinOutput.
  ///
  /// In en, this message translates to:
  /// **'The borrowed lockpick works more cleanly than your own tool. It is not your craft, but the lock cannot tell the difference.'**
  String get useRoadBobbyPinOutput;

  /// No description provided for @sceneSevenChoiceAskJanaLastSeen.
  ///
  /// In en, this message translates to:
  /// **'Ask Jana when she last saw Mila'**
  String get sceneSevenChoiceAskJanaLastSeen;

  /// No description provided for @sceneSevenChoiceAskJanaTruth.
  ///
  /// In en, this message translates to:
  /// **'Ask what she has not told you'**
  String get sceneSevenChoiceAskJanaTruth;

  /// No description provided for @sceneSevenChoiceTalkTavernkeeper.
  ///
  /// In en, this message translates to:
  /// **'Talk to the tavernkeeper'**
  String get sceneSevenChoiceTalkTavernkeeper;

  /// No description provided for @sceneSevenChoiceAcceptTavernkeeperQuest.
  ///
  /// In en, this message translates to:
  /// **'Pull out the debt ledger as proof'**
  String get sceneSevenChoiceAcceptTavernkeeperQuest;

  /// No description provided for @sceneSevenChoiceInspectRibbon.
  ///
  /// In en, this message translates to:
  /// **'Inspect the blue ribbon'**
  String get sceneSevenChoiceInspectRibbon;

  /// No description provided for @sceneSevenChoiceInspectAsh.
  ///
  /// In en, this message translates to:
  /// **'Inspect the pipe ash'**
  String get sceneSevenChoiceInspectAsh;

  /// No description provided for @sceneSevenChoiceInspectTracks.
  ///
  /// In en, this message translates to:
  /// **'Inspect the cart tracks'**
  String get sceneSevenChoiceInspectTracks;

  /// No description provided for @sceneSevenChoiceSearchStable.
  ///
  /// In en, this message translates to:
  /// **'Search the stable'**
  String get sceneSevenChoiceSearchStable;

  /// No description provided for @sceneSevenChoiceUnlockShedBobbyPin.
  ///
  /// In en, this message translates to:
  /// **'Pick the charcoal-shed lock'**
  String get sceneSevenChoiceUnlockShedBobbyPin;

  /// No description provided for @sceneSevenChoiceUnlockShedKey.
  ///
  /// In en, this message translates to:
  /// **'Open the shed with the tavernkeeper\'s key'**
  String get sceneSevenChoiceUnlockShedKey;

  /// No description provided for @sceneSevenChoiceForceShed.
  ///
  /// In en, this message translates to:
  /// **'Force the charcoal-shed door'**
  String get sceneSevenChoiceForceShed;

  /// No description provided for @sceneSevenChoiceTellMilaMotherKnows.
  ///
  /// In en, this message translates to:
  /// **'\"She knows. She is looking for you.\"'**
  String get sceneSevenChoiceTellMilaMotherKnows;

  /// No description provided for @sceneSevenTellMilaMotherKnowsOutput.
  ///
  /// In en, this message translates to:
  /// **'\"She knows. She is looking for you.\" Only then does Mila allow herself one short sob. She trusts you enough to stand.'**
  String get sceneSevenTellMilaMotherKnowsOutput;

  /// No description provided for @sceneSevenChoiceWarnMila.
  ///
  /// In en, this message translates to:
  /// **'\"Stay quiet if you want to live.\"'**
  String get sceneSevenChoiceWarnMila;

  /// No description provided for @sceneSevenWarnMilaOutput.
  ///
  /// In en, this message translates to:
  /// **'Mila nods without question. She will obey, but now she fears you almost as much as the people behind the door.'**
  String get sceneSevenWarnMilaOutput;

  /// No description provided for @sceneSevenChoiceAskMilaSaw.
  ///
  /// In en, this message translates to:
  /// **'Ask Mila what she saw'**
  String get sceneSevenChoiceAskMilaSaw;

  /// No description provided for @sceneSevenChoiceRescueFight.
  ///
  /// In en, this message translates to:
  /// **'Fight your way out with Mila'**
  String get sceneSevenChoiceRescueFight;

  /// No description provided for @sceneSevenChoiceRescueStealth.
  ///
  /// In en, this message translates to:
  /// **'Get Mila out unseen'**
  String get sceneSevenChoiceRescueStealth;

  /// No description provided for @sceneSevenChoiceRescueDeception.
  ///
  /// In en, this message translates to:
  /// **'Deceive the band about the buyer'**
  String get sceneSevenChoiceRescueDeception;

  /// No description provided for @sceneSevenChoicePayBandForMila.
  ///
  /// In en, this message translates to:
  /// **'Pay the band for Mila'**
  String get sceneSevenChoicePayBandForMila;

  /// No description provided for @sceneSevenChoiceSellMilaToBand.
  ///
  /// In en, this message translates to:
  /// **'Sell Mila to Mali Radojica'**
  String get sceneSevenChoiceSellMilaToBand;

  /// No description provided for @sceneSevenChoiceDoubleAgentRescueMila.
  ///
  /// In en, this message translates to:
  /// **'Betray the band and get Mila out'**
  String get sceneSevenChoiceDoubleAgentRescueMila;

  /// No description provided for @sceneSevenChoiceBandCommit.
  ///
  /// In en, this message translates to:
  /// **'Commit to the band'**
  String get sceneSevenChoiceBandCommit;

  /// No description provided for @sceneSevenChoiceBandDoubleAgent.
  ///
  /// In en, this message translates to:
  /// **'Take the job to betray them'**
  String get sceneSevenChoiceBandDoubleAgent;

  /// No description provided for @sceneSevenChoiceRobEveryone.
  ///
  /// In en, this message translates to:
  /// **'Betray Jana and the band'**
  String get sceneSevenChoiceRobEveryone;

  /// No description provided for @sceneSevenChoiceHandMilaBuyer.
  ///
  /// In en, this message translates to:
  /// **'Hand Mila to the buyer'**
  String get sceneSevenChoiceHandMilaBuyer;

  /// No description provided for @sceneSevenChoiceConsensualIntimacy.
  ///
  /// In en, this message translates to:
  /// **'Stay when Jana comes to you'**
  String get sceneSevenChoiceConsensualIntimacy;

  /// No description provided for @sceneSevenJanaExtendedIntroOutput.
  ///
  /// In en, this message translates to:
  /// **'Jana does not look like a woman waiting for rescue. She looks like a woman who has counted every person in the room and decided none belongs to her. The red shawl lies low across her shoulder, arranged like a curtain over a window. If you came to ask my price, ask when my child is alive, she says softly. In this tavern, some sentences are heard even when whispered.'**
  String get sceneSevenJanaExtendedIntroOutput;

  /// No description provided for @sceneSevenBandArrivesAtCoalShedOutput.
  ///
  /// In en, this message translates to:
  /// **'The conversation ends when wet gravel grinds outside the charcoal shed. One pair of footsteps stops at the door. Another moves beneath the window. A third remains farther back, where a man can watch both exits. Kele\'s voice comes through the wood: \"Long talk for someone who only came for coal.\" Mali Radojica tells him to be quiet. The handle begins to turn. They have come for Mila.'**
  String get sceneSevenBandArrivesAtCoalShedOutput;

  /// No description provided for @sceneEightTitle.
  ///
  /// In en, this message translates to:
  /// **'Scene 8 - Song at the old ford'**
  String get sceneEightTitle;

  /// No description provided for @sceneEightBody.
  ///
  /// In en, this message translates to:
  /// **'The road from the tavern descends toward the Valley before the Valley shows you a single house.\n\nFirst comes the water, grinding stone beyond the willows. Mud grips your boots. The air smells of shells, wet wood, and something sweet that does not belong to the river.\n\nThen you hear a song. Around the bend lies an overturned merchant cart, its wares scattered but not taken. A thin man in a once-expensive green coat sits on the axle, blood on his lip and a small tambourine with a broken string in his hand.\n\n\"Nešo,\" he says. \"But Nešo is for mothers, debts, and people trying to arrest me. You call me Shonelica. And now that we are friends, help me get my sister back before I start looking desperate.\"'**
  String get sceneEightBody;

  /// No description provided for @sceneEightChoiceObserveShonelica.
  ///
  /// In en, this message translates to:
  /// **'Observe the man and cart before approaching'**
  String get sceneEightChoiceObserveShonelica;

  /// No description provided for @sceneEightObserveShonelicaOutput.
  ///
  /// In en, this message translates to:
  /// **'You hold back. His voice keeps the tune, but his foot does not, and his eyes return to the willows. Two purses of copper still lie beneath the cart. Common thieves would not leave them. They took someone and one small bag, then scattered the rest to make the attack look simple.'**
  String get sceneEightObserveShonelicaOutput;

  /// No description provided for @sceneEightChoiceAskWhatHappened.
  ///
  /// In en, this message translates to:
  /// **'\"What happened?\"'**
  String get sceneEightChoiceAskWhatHappened;

  /// No description provided for @sceneEightAskWhatHappenedOutput.
  ///
  /// In en, this message translates to:
  /// **'\"Four of them,\" Nešo says. Two held him while the fourth took Dunja, his sister. She shoved him under the cart before they bound her and carried her toward the water. His smile remains, but his voice stops acting. \"They did not take the silver.\"'**
  String get sceneEightAskWhatHappenedOutput;

  /// No description provided for @sceneEightChoiceAskNickname.
  ///
  /// In en, this message translates to:
  /// **'\"Why do you call yourself Shonelica?\"'**
  String get sceneEightChoiceAskNickname;

  /// No description provided for @sceneEightAskNicknameOutput.
  ///
  /// In en, this message translates to:
  /// **'\"Because Nešo sounds like a man who owes you two coins and an apology. Shonelica sounds like a man you will forgive for both.\" He studies you. \"And you look like a man who could use a name he chose himself.\" The words strike somewhere that is not a wound. He is wise enough not to ask.'**
  String get sceneEightAskNicknameOutput;

  /// No description provided for @sceneEightChoiceRobShonelica.
  ///
  /// In en, this message translates to:
  /// **'Rob him and keep walking'**
  String get sceneEightChoiceRobShonelica;

  /// No description provided for @sceneEightRobShonelicaOutput.
  ///
  /// In en, this message translates to:
  /// **'You take his copper, a silver clasp, and the last intact perfume bottle. When you reach for the tambourine, he holds it to his chest. \"It is worth nothing.\" — \"Then you will not miss it.\" He does not sing as you leave. Behind you remain a man without a sister and a song without a voice.'**
  String get sceneEightRobShonelicaOutput;

  /// No description provided for @sceneEightChoiceRefuseQuest.
  ///
  /// In en, this message translates to:
  /// **'\"I do not have time.\"'**
  String get sceneEightChoiceRefuseQuest;

  /// No description provided for @sceneEightRefuseQuestOutput.
  ///
  /// In en, this message translates to:
  /// **'Nešo nods as if you told him the hour. \"Nobody has time until somebody of theirs disappears.\" The song returns behind you as you walk away. It is worse now, not because his voice is weaker, but because he knows nobody is listening.'**
  String get sceneEightRefuseQuestOutput;

  /// No description provided for @sceneEightChoiceAcceptForPayment.
  ///
  /// In en, this message translates to:
  /// **'\"I will help if you pay.\"'**
  String get sceneEightChoiceAcceptForPayment;

  /// No description provided for @sceneEightAcceptForPaymentOutput.
  ///
  /// In en, this message translates to:
  /// **'Nešo does not pretend to be offended. He offers six silver coins, two clasps he can sell as silver to people who do not bite metal, and an innkeeper\'s debt in Lower Valley. \"Bring Dunja back alive and choose which part of my future pays you.\"'**
  String get sceneEightAcceptForPaymentOutput;

  /// No description provided for @sceneEightChoiceAcceptWithoutPayment.
  ///
  /// In en, this message translates to:
  /// **'\"I will help. Keep your money.\"'**
  String get sceneEightChoiceAcceptWithoutPayment;

  /// No description provided for @sceneEightAcceptWithoutPaymentOutput.
  ///
  /// In en, this message translates to:
  /// **'For the first time Nešo looks at you without a smile. \"Do not give a man like me a reason to trust you. We become tiresome.\" He takes the tambourine and stands through the pain. \"Fine. Then I pay by coming with you.\"'**
  String get sceneEightAcceptWithoutPaymentOutput;

  /// No description provided for @sceneEightChoiceAskKidnappers.
  ///
  /// In en, this message translates to:
  /// **'Ask about the kidnappers'**
  String get sceneEightChoiceAskKidnappers;

  /// No description provided for @sceneEightAskAboutKidnappersOutput.
  ///
  /// In en, this message translates to:
  /// **'One was broad, one coughed, and one smelled of burned honey. The fourth had a scar over his left brow and gray hair on only one side. They called him Vidan. The name opens no memory, yet your body answers before your mind: recognition without an image.'**
  String get sceneEightAskAboutKidnappersOutput;

  /// No description provided for @sceneEightChoiceAskDunjaBag.
  ///
  /// In en, this message translates to:
  /// **'Ask what Dunja carried'**
  String get sceneEightChoiceAskDunjaBag;

  /// No description provided for @sceneEightAskAboutDunjaBagOutput.
  ///
  /// In en, this message translates to:
  /// **'They took only Dunja\'s yellow bag: thread, needles, dyes, a mirror shard, and blue salt used for cloth and mildew. Silver and perfume remained. They took a woman and something most people would not know how to sell. The attack has a shape now, but not yet a reason.'**
  String get sceneEightAskAboutDunjaBagOutput;

  /// No description provided for @sceneEightChoiceSearchCart.
  ///
  /// In en, this message translates to:
  /// **'Search the cart and ground'**
  String get sceneEightChoiceSearchCart;

  /// No description provided for @sceneEightSearchCartOutput.
  ///
  /// In en, this message translates to:
  /// **'You find pale mud made from crushed river shells, wet reed seed, and a torn sleeve stained with black resin that smells of sweet smoke. \"Not tobacco,\" Nešo says. \"I know what people look like after breathing too much of it.\"'**
  String get sceneEightSearchCartOutput;

  /// No description provided for @sceneEightChoiceFollowTrail.
  ///
  /// In en, this message translates to:
  /// **'Follow the tracks through the willows'**
  String get sceneEightChoiceFollowTrail;

  /// No description provided for @sceneEightFollowPartialTrailOutput.
  ///
  /// In en, this message translates to:
  /// **'The tracks vanish where ash was scattered over wet earth, but thin resin marks remain on branches. Beyond the last willow stands a leaning hut. Behind it, hidden by woven fencing, grows a garden too green and too carefully concealed.'**
  String get sceneEightFollowPartialTrailOutput;

  /// No description provided for @sceneEightChoiceApproachTomaHut.
  ///
  /// In en, this message translates to:
  /// **'Approach the leaning hut'**
  String get sceneEightChoiceApproachTomaHut;

  /// No description provided for @sceneEightApproachTomaHutOutput.
  ///
  /// In en, this message translates to:
  /// **'An old man meets you before the door, hoe in one hand and a clay pipe in the other. Its smoke smells like the torn sleeve. \"You lost the road.\" Nešo eyes the ordered rows. \"And you found summer.\" The old man watches only you. His hoe shifts like a warning.'**
  String get sceneEightApproachTomaHutOutput;

  /// No description provided for @sceneEightChoiceAskTomaGarden.
  ///
  /// In en, this message translates to:
  /// **'Ask Toma about the garden'**
  String get sceneEightChoiceAskTomaGarden;

  /// No description provided for @sceneEightAskTomaGardenOutput.
  ///
  /// In en, this message translates to:
  /// **'Toma calls it medicine, but the far rows are rotting. \"I need blue salt to stop the fungus.\" Nešo\'s smile dies. \"Dunja carried blue salt.\" The old man\'s hand tightens, not because he knows Dunja, but because he knows who would seek what she carried.'**
  String get sceneEightAskTomaGardenOutput;

  /// No description provided for @sceneEightChoiceInspectGarden.
  ///
  /// In en, this message translates to:
  /// **'Inspect the plants'**
  String get sceneEightChoiceInspectGarden;

  /// No description provided for @sceneEightInspectTomaGardenOutput.
  ///
  /// In en, this message translates to:
  /// **'Mint, wormwood, and yarrow line the outside, enough to satisfy a glance from the road. Behind them, waxy stalks have been cut near the root to bleed dark resin. Toma does not harvest these plants as medicine. He milks them. One resin cake is wrapped in the same greasy cloth found at the cart.'**
  String get sceneEightInspectTomaGardenOutput;

  /// No description provided for @sceneEightChoiceSearchTomaHut.
  ///
  /// In en, this message translates to:
  /// **'Search the hut'**
  String get sceneEightChoiceSearchTomaHut;

  /// No description provided for @sceneEightSearchTomaHutOutput.
  ///
  /// In en, this message translates to:
  /// **'Beneath a floorboard you find scales, lead weights, waxed packets, and a map of two split willows by the water. Its back reads: \"four cakes—old ford; two bags—scarred man; blue salt—double measure.\" Toma fills the doorway. \"You do not know what you see.\" — \"I know enough.\"'**
  String get sceneEightSearchTomaHutOutput;

  /// No description provided for @sceneEightChoiceConfrontTomaTrade.
  ///
  /// In en, this message translates to:
  /// **'\"Who buys your Dreamer resin?\"'**
  String get sceneEightChoiceConfrontTomaTrade;

  /// No description provided for @sceneEightConfrontTomaTradeOutput.
  ///
  /// In en, this message translates to:
  /// **'Toma admits making resin for the river men. He told them traveling dyers carry blue salt and promised double measure for a full bag. \"I never told them to take a woman.\" Nešo steps close. \"You only described which bag to look for.\" Toma has no answer that absolves him.'**
  String get sceneEightConfrontTomaTradeOutput;

  /// No description provided for @sceneEightChoiceThreatenTomaGarden.
  ///
  /// In en, this message translates to:
  /// **'Threaten to burn the crop'**
  String get sceneEightChoiceThreatenTomaGarden;

  /// No description provided for @sceneEightThreatenTomaGardenOutput.
  ///
  /// In en, this message translates to:
  /// **'You hold an unlit lamp over the dry cloth. \"One spark and half the Valley sees what you hid.\" His hoe falls. \"Old ferry camp, north bank, two willows split by lightning. Vidan leads them.\" Toma lowers his gaze when you say Dunja is not goods. \"To him, she is.\"'**
  String get sceneEightThreatenTomaGardenOutput;

  /// No description provided for @sceneEightChoiceBargainToma.
  ///
  /// In en, this message translates to:
  /// **'Promise blue salt if Dunja survives'**
  String get sceneEightChoiceBargainToma;

  /// No description provided for @sceneEightBargainWithTomaOutput.
  ///
  /// In en, this message translates to:
  /// **'\"If we bring her back alive, you may speak with her. If not, you get no grain.\" Toma calculates the worth of his crop and points to the old ford, warning of a bell tied to the reeds. Outside Nešo says, \"You did not promise him the salt.\" — \"I promised a conversation.\"'**
  String get sceneEightBargainWithTomaOutput;

  /// No description provided for @sceneEightChoiceMakeTomaUnderstand.
  ///
  /// In en, this message translates to:
  /// **'\"They did not take a bag. They took a woman.\"'**
  String get sceneEightChoiceMakeTomaUnderstand;

  /// No description provided for @sceneEightMakeTomaUnderstandOutput.
  ///
  /// In en, this message translates to:
  /// **'\"I did not know,\" Toma says. \"Now you do. That changes what you do next.\" At last he gives you the location and a grafting knife, explaining that the cage has a soft hinge pin. Nešo does not thank him; he has not earned that. But he takes the knife.'**
  String get sceneEightMakeTomaUnderstandOutput;

  /// No description provided for @sceneEightChoiceFindCamp.
  ///
  /// In en, this message translates to:
  /// **'Find the old ford'**
  String get sceneEightChoiceFindCamp;

  /// No description provided for @sceneEightFindRiverCampOutput.
  ///
  /// In en, this message translates to:
  /// **'Two lightning-split willows hide an old ferry camp: four men, two reed huts, a dead boat, and a cage built from merchant-cart parts. Dunja sits bound but upright. Vidan stands by the fire. Something inside you moves before you fully see his face. Your body remembers him.'**
  String get sceneEightFindRiverCampOutput;

  /// No description provided for @sceneEightChoiceObserveCamp.
  ///
  /// In en, this message translates to:
  /// **'Observe the camp'**
  String get sceneEightChoiceObserveCamp;

  /// No description provided for @sceneEightObserveBanditCampOutput.
  ///
  /// In en, this message translates to:
  /// **'From the reeds you learn the four men\'s positions, the boat, and the old winch rope that could fall between fire and cage. The lock is small and the hinge pin soft. Dunja has already drawn a needle from her hem and works at the rope. She is not waiting for rescue. She is making time.'**
  String get sceneEightObserveBanditCampOutput;

  /// No description provided for @sceneEightChoiceRecognizeVidan.
  ///
  /// In en, this message translates to:
  /// **'Study the familiar bandit'**
  String get sceneEightChoiceRecognizeVidan;

  /// No description provided for @sceneEightRecognizeVidanOutput.
  ///
  /// In en, this message translates to:
  /// **'Vidan touches his knife three times and the world folds: rain, wet rope, crates sealed with church wax. Your old voice orders that the last must not cross. Your hand cuts the ferry line; three crates and gleaming bottles vanish into the flood. Someone shouts your name, but the memory swallows it. You return to the reeds with a knife in hand.'**
  String get sceneEightRecognizeVidanOutput;

  /// No description provided for @sceneEightChoiceAskVidanMemory.
  ///
  /// In en, this message translates to:
  /// **'\"Where do I know you from?\"'**
  String get sceneEightChoiceAskVidanMemory;

  /// No description provided for @sceneEightAskVidanMemoryOutput.
  ///
  /// In en, this message translates to:
  /// **'Vidan recognizes you. \"Gray Ford. Seven nights before the church. I held the ferry for your people—clean boots, church wax, crates. Then you cut the line, burned the ledger, and sent half their blessing downriver.\" He thought you dead. Now he knows many people will pay to learn they were wrong.'**
  String get sceneEightAskVidanMemoryOutput;

  /// No description provided for @sceneEightChoiceShowKeyVidan.
  ///
  /// In en, this message translates to:
  /// **'Show Vidan the dark key'**
  String get sceneEightChoiceShowKeyVidan;

  /// No description provided for @sceneEightShowKeyToVidanOutput.
  ///
  /// In en, this message translates to:
  /// **'Vidan\'s smile dies when he sees the key. \"Put it away.\" He does not know what it opens, but he knows the mark. \"People carrying that sign do not open doors. They decide who stays behind them.\" Dunja notices that the leader is uncertain for the first time.'**
  String get sceneEightShowKeyToVidanOutput;

  /// No description provided for @sceneEightChoicePreparedFight.
  ///
  /// In en, this message translates to:
  /// **'Attack with a plan'**
  String get sceneEightChoicePreparedFight;

  /// No description provided for @sceneEightPreparedFightSuccessOutput.
  ///
  /// In en, this message translates to:
  /// **'You do not attack four men. You attack their arrangement. The winch crashes through camp; Dunja drives her needle into the guard\'s hand, and Nešo\'s ruined tambourine steals their eyes. Your body reads Vidan\'s feint before it begins. When the fight ends, two men are dead, a third cannot run, and Vidan kneels disarmed. Dunja opens her own cage. \"You are late,\" she tells Nešo, then embraces him.'**
  String get sceneEightPreparedFightSuccessOutput;

  /// No description provided for @sceneEightChoiceRecklessFight.
  ///
  /// In en, this message translates to:
  /// **'Attack without preparation'**
  String get sceneEightChoiceRecklessFight;

  /// No description provided for @sceneEightRecklessFightDeathOutput.
  ///
  /// In en, this message translates to:
  /// **'You move before you understand their positions. That is the whole mistake. Your body can remember battle; it cannot invent blood, armor, or an angle you never studied. You fall into shallow water as Nešo cries Dunja\'s name. Vidan says, \"He should have stayed dead.\" The river carries away the rest.'**
  String get sceneEightRecklessFightDeathOutput;

  /// No description provided for @sceneEightChoiceShonelicaDistract.
  ///
  /// In en, this message translates to:
  /// **'Have Shonelica distract them with a song'**
  String get sceneEightChoiceShonelicaDistract;

  /// No description provided for @sceneEightShonelicaDistractionOutput.
  ///
  /// In en, this message translates to:
  /// **'Nešo walks onto the path singing something obscenely cheerful. \"I seek four bandits, one sister, and an audience with very low standards!\" Two men move toward him, Vidan turns, and the guard laughs. Dunja does not. She hears her brother sing the verses in the wrong order and reaches for the hinge. She is ready.'**
  String get sceneEightShonelicaDistractionOutput;

  /// No description provided for @sceneEightChoiceUnlockCage.
  ///
  /// In en, this message translates to:
  /// **'Pick the cage lock'**
  String get sceneEightChoiceUnlockCage;

  /// No description provided for @sceneEightUnlockCageOutput.
  ///
  /// In en, this message translates to:
  /// **'The pick enters the lock while Nešo sings. Dunja catches the door before it squeals, slips through the reeds, and retrieves her bag. Vidan turns as her scarf vanishes behind a willow. He recognizes you. You raise a finger to your lips like an old command. One breath passes without alarm. It is enough.'**
  String get sceneEightUnlockCageOutput;

  /// No description provided for @sceneEightChoiceCutCagePin.
  ///
  /// In en, this message translates to:
  /// **'Cut the cage pin with a knife'**
  String get sceneEightChoiceCutCagePin;

  /// No description provided for @sceneEightCutCagePinOutput.
  ///
  /// In en, this message translates to:
  /// **'Your knife works beneath the soft pin while Dunja presses from the far side with her needle. \"On three.\" The pin breaks before two. She squeezes through as Nešo misses a note so horribly that the bandits\' laughter covers the metal falling into mud.'**
  String get sceneEightCutCagePinOutput;

  /// No description provided for @sceneEightChoiceNegotiateBlueSalt.
  ///
  /// In en, this message translates to:
  /// **'Bargain with the blue salt'**
  String get sceneEightChoiceNegotiateBlueSalt;

  /// No description provided for @sceneEightNegotiateBlueSaltOutput.
  ///
  /// In en, this message translates to:
  /// **'You claim Toma cannot use the salt without Dunja. \"Blue salt kills roots if used wrong,\" she lies without hesitation. Vidan releases her because a living person is more useful than a dead one, not because he remembered she was human. The bandits and Toma\'s trade survive with her.'**
  String get sceneEightNegotiateBlueSaltOutput;

  /// No description provided for @sceneEightChoiceRansomDunja.
  ///
  /// In en, this message translates to:
  /// **'Ransom Dunja'**
  String get sceneEightChoiceRansomDunja;

  /// No description provided for @sceneEightRansomDunjaOutput.
  ///
  /// In en, this message translates to:
  /// **'You lay coin and valuable equipment in the mud. Vidan counts everything twice and unlocks the cage. \"If she talks about us—\" — \"Then you sold her to the wrong man.\" For a moment he sees an old memory in your face, then releases Dunja.'**
  String get sceneEightRansomDunjaOutput;

  /// No description provided for @sceneEightChoiceTakeBanditCut.
  ///
  /// In en, this message translates to:
  /// **'Take Vidan\'s money and leave'**
  String get sceneEightChoiceTakeBanditCut;

  /// No description provided for @sceneEightTakeBanditCutOutput.
  ///
  /// In en, this message translates to:
  /// **'Vidan throws you a heavy purse. Toma gets salt, they get resin, and you get a reason not to remember this bank. Dunja watches without begging. You take the money while Nešo\'s song beyond the willows still believes it is distracting them for you. He does not know it needed to distract you from the man inside you.'**
  String get sceneEightTakeBanditCutOutput;

  /// No description provided for @sceneEightChoiceSpareVidan.
  ///
  /// In en, this message translates to:
  /// **'Spare Vidan'**
  String get sceneEightChoiceSpareVidan;

  /// No description provided for @sceneEightSpareVidanOutput.
  ///
  /// In en, this message translates to:
  /// **'Vidan says he will tell the network you live, but gives you the clean-booted man\'s name: Orven, now in Lower Valley. You take his knife and release him. \"You still make the same mistake,\" he says. \"You leave witnesses.\" He vanishes before you decide whether it was threat or advice.'**
  String get sceneEightSpareVidanOutput;

  /// No description provided for @sceneEightChoiceKillVidan.
  ///
  /// In en, this message translates to:
  /// **'Kill Vidan'**
  String get sceneEightChoiceKillVidan;

  /// No description provided for @sceneEightKillVidanOutput.
  ///
  /// In en, this message translates to:
  /// **'Vidan knows before you show the choice. \"I knew they did not take everything from you.\" He does not beg. You finish quickly. As you wipe the knife, you see a younger Vidan holding the ferry line. Then you left him alive. Now you do not. You cannot tell which version of you was the mistake.'**
  String get sceneEightKillVidanOutput;

  /// No description provided for @sceneEightChoiceAskDunjaBlueSalt.
  ///
  /// In en, this message translates to:
  /// **'Ask Dunja about the blue salt'**
  String get sceneEightChoiceAskDunjaBlueSalt;

  /// No description provided for @sceneEightDunjaBlueSaltRevealOutput.
  ///
  /// In en, this message translates to:
  /// **'Dunja empties the taken bag, then opens her skirt hem and draws out a second packet. She lied that more salt existed so the bandits would need her alive. \"Who told them what I carried?\" she asks. You and Nešo exchange a look. The truth is heavier than the packet in her hand.'**
  String get sceneEightDunjaBlueSaltRevealOutput;

  /// No description provided for @sceneEightChoiceReturnBlueSalt.
  ///
  /// In en, this message translates to:
  /// **'Return the blue salt to Dunja'**
  String get sceneEightChoiceReturnBlueSalt;

  /// No description provided for @sceneEightReturnBlueSaltOutput.
  ///
  /// In en, this message translates to:
  /// **'You give the packet to Dunja. Toma may lose his crop and the bandits may find another grower. \"Lovely when a good deed fixes everything,\" Nešo says. Dunja elbows him. \"It did not fix everything, but it fixed me.\" Less than victory. Enough.'**
  String get sceneEightReturnBlueSaltOutput;

  /// No description provided for @sceneEightChoiceGiveSaltToma.
  ///
  /// In en, this message translates to:
  /// **'Give the blue salt to Toma'**
  String get sceneEightChoiceGiveSaltToma;

  /// No description provided for @sceneEightGiveBlueSaltToTomaOutput.
  ///
  /// In en, this message translates to:
  /// **'Toma takes the packet like a man given his breath back. Nešo no longer smiles. \"It was not her bargain.\" Toma brings silver, resin, and a river-trader token. \"For the road.\" — \"For somebody else\'s weakness,\" Dunja answers. The garden already looks greener because you know what it will become.'**
  String get sceneEightGiveBlueSaltToTomaOutput;

  /// No description provided for @sceneEightChoiceDestroyOperation.
  ///
  /// In en, this message translates to:
  /// **'Destroy the salt and Toma\'s garden'**
  String get sceneEightChoiceDestroyOperation;

  /// No description provided for @sceneEightDestroyTomaOperationOutput.
  ///
  /// In en, this message translates to:
  /// **'You pour the salt into the river and burn only the hidden rows, not the hut holding Toma\'s years and food. Waxy leaves burn with sweet black smoke. \"I could have stopped,\" Toma says. \"You did not.\" Perhaps you ended one trade, not the network, but this crop will poison no more nights.'**
  String get sceneEightDestroyTomaOperationOutput;

  /// No description provided for @sceneEightChoiceTakeReward.
  ///
  /// In en, this message translates to:
  /// **'Take the promised reward'**
  String get sceneEightChoiceTakeReward;

  /// No description provided for @sceneEightTakeShonelicaRewardOutput.
  ///
  /// In en, this message translates to:
  /// **'Nešo places six silver coins on the chest. No bargaining, no false clasp. \"I said six.\" Dunja reties the tambourine string; her hands shake, but the knot holds. You take the money. \"Do not get used to it,\" Nešo says. \"Shonelica has a reputation.\"'**
  String get sceneEightTakeShonelicaRewardOutput;

  /// No description provided for @sceneEightChoiceRefuseLateReward.
  ///
  /// In en, this message translates to:
  /// **'Refuse the reward after all'**
  String get sceneEightChoiceRefuseLateReward;

  /// No description provided for @sceneEightRefuseLateRewardOutput.
  ///
  /// In en, this message translates to:
  /// **'The silver stays on the chest. Dunja tries to name it payment for blood and equipment, but you refuse. At last she returns it to the purse. \"Fine. Then we owe you a favor,\" she says. \"That is usually more expensive.\"'**
  String get sceneEightRefuseLateRewardOutput;

  /// No description provided for @sceneEightChoiceAcceptShonelicaContact.
  ///
  /// In en, this message translates to:
  /// **'Accept Nešo\'s song and contact'**
  String get sceneEightChoiceAcceptShonelicaContact;

  /// No description provided for @sceneEightShonelicaAllyOutput.
  ///
  /// In en, this message translates to:
  /// **'Nešo gives you a wooden token carved with a tambourine. At the market under three bells, show it to the woman who sells empty bottles. Dunja repairs the string while Nešo sings of a nameless man who cut the river before the river cut him. You dislike how good it sounds—and how your body knows the melody.'**
  String get sceneEightShonelicaAllyOutput;

  /// No description provided for @sceneEightChoiceLeaveForValley.
  ///
  /// In en, this message translates to:
  /// **'Continue into the Valley'**
  String get sceneEightChoiceLeaveForValley;

  /// No description provided for @sceneEightLeaveForValleyOutput.
  ///
  /// In en, this message translates to:
  /// **'The river remains behind you, but not its sound. Gray Ford. Seven nights before the church. You cut the rope, and someone tried to erase you for it. Roofs, chimneys, and three roads emerge through the mist. Orven is somewhere ahead; perhaps others already know a dead man walks. You enter without a name, but no longer without a trail.'**
  String get sceneEightLeaveForValleyOutput;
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
