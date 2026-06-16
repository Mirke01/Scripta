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

  /// Label for the button that saves the current chapter route and progress locally
  ///
  /// In en, this message translates to:
  /// **'Save Game'**
  String get saveGameButton;

  /// Snackbar message shown after the current game progress is saved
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

  /// No description provided for @sceneOneForceDoorSuccessOutput.
  ///
  /// In en, this message translates to:
  /// **'You set your shoulder against the door.\nThis time the world does not flee from you. Your legs are still weak, but they obey. Your hands tremble, but they do not give up.\nYou strike once. The wood groans. The second time you aim lower, where damp has eaten the edge. You do not know why there. You only see that it is weaker. The third blow breaks something in the frame. Not the lock. The wood around it.\nCold air enters through the crack.\nThe door opens enough for you to slip through.'**
  String get sceneOneForceDoorSuccessOutput;

  /// No description provided for @sceneOnePickLockOutput.
  ///
  /// In en, this message translates to:
  /// **'You push the wire into the lock.\nThe first motion does nothing. The second catches. The third nearly snaps the wire.\nThen you stop trying by force. You only listen. Metal scrapes metal. Somewhere inside, a small tooth refuses to move.\nYour fingers steady. Your breathing slows.\nThat frightens you. A man who woke among the dead should not pick a lock this calmly.\nYou press once more.\nClick.\nThe lock gives.'**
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
  /// **'The letter says:\n\nDo not wait for me by the square. My husband locked the back door, and old Portforio watches through the window even when he sleeps.\nIf you are still alive when this passes, go to the dry creek. Where the stone splits - do not take the left path. The left leads to Ravnica.\nThe right leads where even the dead do not ask for a name.\nDo not come if you cough.\nDo not come if you stood in the line.'**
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

  /// Title for the chapter selection screen
  ///
  /// In en, this message translates to:
  /// **'Chapter Select'**
  String get chapterSelectTitle;

  /// Label for the back button to return to the main menu
  ///
  /// In en, this message translates to:
  /// **'Back to Menu'**
  String get backToMenuButton;

  /// Title for Male Protagonist Chapter 1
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
