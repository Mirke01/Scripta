// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get helloWorld => 'Hello World!';

  @override
  String get login => 'Login';

  @override
  String get signInToContinue => 'Sign in to continue';

  @override
  String get email => 'Email';

  @override
  String get enterEmailHint => 'Enter your email here';

  @override
  String get password => 'Password';

  @override
  String get enterPasswordHint => 'Enter your password here';

  @override
  String get notRegisteredYet => 'Not registered yet? Register here';

  @override
  String get errorUserNotFound => 'User not found';

  @override
  String get errorWrongCredentials => 'Wrong credentials!';

  @override
  String get errorAuthError => 'Authentication error';

  @override
  String get register => 'Register';

  @override
  String get createAccountToGetStarted => 'Create an account to get started';

  @override
  String get alreadyRegistered => 'Already registered? Login here';

  @override
  String get errorWeakPassword => 'Weak Password';

  @override
  String get errorEmailAlreadyInUse => 'Email already in use';

  @override
  String get errorInvalidEmail => 'This is an invalid email';

  @override
  String get errorFailedToRegister => 'Failed to Register';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get quickGoogleSignIn => 'Quick sign-in with Google';

  @override
  String get orViaEmail => '— or via email —';

  @override
  String get authEpigraph =>
      '\"Every choice leaves its mark in stone or blood.\"';

  @override
  String get sessionKeptHint => 'Session stays signed in';

  @override
  String get passwordStrengthLabel => 'Seal strength';

  @override
  String get passwordStrengthWeak => 'Spark';

  @override
  String get passwordStrengthMedium => 'Flame';

  @override
  String get passwordStrengthStrong => 'Forgefire';

  @override
  String get orContinueWith => 'or';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get confirmPasswordHint => 'Re-enter your password';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get resetPasswordTitle => 'Reset Password';

  @override
  String get resetPasswordDescription =>
      'Enter your email address and we will send you a password reset link.';

  @override
  String get sendResetLink => 'Send Link';

  @override
  String get passwordResetSent =>
      'A password reset link has been sent to your email.';

  @override
  String get errorEmptyEmail => 'Please enter your email address.';

  @override
  String get errorEmptyPassword => 'Please enter your password.';

  @override
  String get errorPasswordsDoNotMatch => 'Passwords do not match.';

  @override
  String get errorTooManyRequests =>
      'Too many failed attempts. Please try again in a few minutes.';

  @override
  String get errorNetworkFailed =>
      'Network error. Please check your connection and try again.';

  @override
  String get errorAccountExistsDifferentCredential =>
      'An account already exists with this email using a different sign-in method.';

  @override
  String get errorDialogTitle => 'Notice';

  @override
  String get okButton => 'OK';

  @override
  String get verifyEmailTitle => 'Verify email';

  @override
  String get verifyYourEmail => 'Verify your email';

  @override
  String get verificationEmailSent =>
      'We\'ve sent you a verification email. Please check your inbox.';

  @override
  String get checkSpamFolderInstruction =>
      'If you don\'t see it, check your spam/junk folder and the Promotions tab.';

  @override
  String get resendVerification => 'Resend verification';

  @override
  String get restart => 'Restart';

  @override
  String get mainMenuTitle => 'Main menu';

  @override
  String get signOutTitle => 'Sign out';

  @override
  String get logoutConfirmation => 'Are you sure you want to log out?';

  @override
  String get cancel => 'Cancel';

  @override
  String get logout => 'Log out';

  @override
  String get newGame => 'New Game';

  @override
  String get loadGame => 'Load Game';

  @override
  String get selectCampaignLocked => 'Select Campaign (Locked)';

  @override
  String get chapterSelect => 'Chapter Select';

  @override
  String get settings => 'Settings';

  @override
  String get createNewGameTitle => 'Create New Game - Choose a slot (up to 5)';

  @override
  String get loadGameTitle => 'Load Game - Select a save slot (up to 5)';

  @override
  String get newSlot => 'New Slot';

  @override
  String get saveSlot => 'Save Slot';

  @override
  String get start => 'Start';

  @override
  String get load => 'Load';

  @override
  String get emptySlot => 'Empty slot';

  @override
  String get allocatedSlot => 'Allocated';

  @override
  String get deleteSlot => 'Delete';

  @override
  String get deleteSlotConfirmationTitle => 'Delete game slot?';

  @override
  String get deleteSlotConfirmationMessage =>
      'Are you sure you want to delete this slot? This will remove its autosave and all manual saves.';

  @override
  String get deleteSaveConfirmationTitle => 'Delete save game?';

  @override
  String get deleteSaveConfirmationMessage =>
      'Are you sure you want to delete this saved game? This only removes this manual save slot.';

  @override
  String get startOrLoadGameSlotFirst => 'Start or load a game slot first.';

  @override
  String get saveGameButton => 'Save Game';

  @override
  String get saveGameSuccessMessage => 'Game saved successfully!';

  @override
  String get previousChoicesButton => 'See previous choices';

  @override
  String get previousChoicesTitle => 'Previous choices';

  @override
  String get language => 'Language';

  @override
  String get changeLanguageOption => 'Change Language';

  @override
  String get quitGameOption => 'Quit';

  @override
  String get gameOverTitle => 'Game Over';

  @override
  String get gameOverClosingText1 =>
      'The dark takes the rest. Your story ends here - unless you choose where to begin again.';

  @override
  String get gameOverClosingText2 =>
      'The road does not mourn you. By dawn, rain has thinned your blood in the dust, and the world has already found another silence to keep.';

  @override
  String get gameOverClosingText3 =>
      'No song carries your name beyond this place. Those who might have remembered you will only remember that someone never arrived.';

  @override
  String get gameOverClosingText4 =>
      'Somewhere beyond the dark, the quiet voice continues without you. It has lost a hand, perhaps, but not its purpose.';

  @override
  String get reloadLastSave => 'Reload last save';

  @override
  String get startOver => 'Start over';

  @override
  String get gameOverNoSaveAvailable => 'No saved game is available.';

  @override
  String get introSceneTitle => 'Prologue';

  @override
  String get introSceneBody =>
      'There are places that refuse for a long time to admit that something has changed.\nMorning comes. Smoke rises. The bell calls.\nAnd the world, for a moment, looks as if it ought to be trusted.\nThen the small things appear.\nA cough that lasts longer than it should.\nDoors that close a little earlier.\nA mother who does not let her child outside, but does not say why.\nA man who crosses himself twice instead of once.\nNo one speaks the truth.\nNot because they do not know it.\nBut because, spoken aloud, it would become real.\nSo they wait.\nThey wait for it to pass.\nThey wait for someone else to admit it first.\nBut some mornings fix nothing.\nThey only bring more silence.\n\nSomewhere beneath the church, a man opens his eyes.\nHe does not know where he is.\nHe does not know his name.\nHe does not know who left him there, or why someone locked him below.\nHe only feels the cold beneath his cheek.\nThe smell of something kept shut away for too long.\nAnd blood under his fingernails that may not be his.\nSomeone locked the door.\nSomeone had a reason.';

  @override
  String get introSceneContinue => 'Continue';

  @override
  String get sceneOneTitle => 'Scene 1 - Awakening in the lower room';

  @override
  String get sceneOneBody =>
      'You wake on stone.\nAt first you think your face is in water. But it is not water. The stone is only cold and wet - from damp, breath, something you do not want to understand.\nYou try to move. Your body barely obeys.\nNo name comes to you.\nNo place answers when you search your memory.\nOnly one question remains: how did you get here?';

  @override
  String get sceneOneChoiceLookAtSelf => 'Look at yourself';

  @override
  String get sceneOneChoiceSearchRoom => 'Search the room';

  @override
  String get sceneOneChoiceInspectWallCorpse =>
      'Inspect the corpse by the wall';

  @override
  String get sceneOneChoiceInspectDoorCorpse =>
      'Inspect the corpse by the door';

  @override
  String get sceneOneChoiceForceDoor => 'Try to force the door';

  @override
  String get sceneOneChoicePickLock => 'Try to pick the lock';

  @override
  String get sceneOneChoiceUnlockDoor => 'Try to unlock the door';

  @override
  String get sceneOneChoiceExitRoom => 'Go outside';

  @override
  String get sceneOneChoiceCallForHelp => 'Call for help';

  @override
  String get sceneOneChoiceInspectThirdCorpse =>
      'Inspect the corpse under the table';

  @override
  String get sceneOneLookAtSelfOutput =>
      'You lower your gaze.\nYou are wearing a coarse peasant shirt. The sleeves are too short. The cloth scratches at your neck – as if it is not yours. On your left wrist you see a paler mark around the skin. Thin, even. As if something had rested there for a long time and is now missing. There is blood under your fingernails. You do not know if it is yours.\nThen you feel a dull, smoldering pain in your side. When you lift the hem of that borrowed shirt, you find a cut. It is not deep, your guts are safe, but it bleeds slowly and stubbornly. You try to make a quick jerk to the side, just to test your reflexes, but sharp pain cuts through you at once and forces you to hunch over.';

  @override
  String get sceneOneSearchRoomFirstOutput =>
      'Your sight slowly clears.\nNot enough for the world to become normal. Only enough for it to stop falling apart. Walls gain edges. The floor becomes floor. The door becomes door.\nWith clarity comes something worse.\nAgainst the cold wall lies a body. Motionless. Twisted at a strange angle, as if someone had simply thrown it there. Another sits by the door, head sunk onto its chest.\nTwo bodies. Two dead.\nThey do not look familiar. Your own name is still missing. Worst of all - you cannot understand why you are the one still breathing.';

  @override
  String get sceneOneSearchRoomRepeatOutput =>
      'You try to look more carefully.\nIt sounds easier than it is. Every time you move your gaze, the room follows it for a moment.\nYou see nothing new. Or you do not yet know how to look properly.';

  @override
  String get sceneOneSearchRoomPotionOutput =>
      'Now you see better.\nAnd because of that, you notice something you missed before. Under the table, barely visible in this shadow, lying down -\nA third body.';

  @override
  String get sceneOneForceDoorFirstOutput =>
      'You approach the door. The wood is thick, damp, reinforced with iron bands.\nYou pull once. It does not move. You pull harder. Something clouds in your stomach and you have to lean your whole body against it until it passes.\nIt is locked. From the other side.';

  @override
  String get sceneOneForceDoorSecondOutput =>
      'You strike it with your shoulder. Pain spills down your arm, dull and deep. White dots flare before your eyes. You have to grab the iron band to keep from falling.\nThe door is not only stronger than you. Right now, it is stronger than the body you have.\n\nSomeone did not want you to get out.';

  @override
  String get sceneOneForceDoorRepeatOutput =>
      'You know you cannot do it. You try because you have no better idea. Your shoulder would be grateful if you stopped.';

  @override
  String get sceneOneForceDoorExhaustedOutput =>
      'You set your shoulder toward the door again, but your body refuses before the blow begins.\nThere is no strength left for this. Not like this. Not until something changes.';

  @override
  String get sceneOneForceDoorSuccessOutput =>
      'You set your shoulder against the door.\nThis time the world does not flee from you. Your legs are still weak, but they obey. Your hands tremble, but they do not give up.\nYou strike once. The wood groans. The second time you aim lower, where damp has eaten the edge. You do not know why there. You only see that it is weaker. The third blow breaks something in the frame. Not the lock. The wood around it.\nCold air enters through the crack.\nThe door opens enough for you to slip through.';

  @override
  String get sceneOnePickLockOutput =>
      'You push the wire into the lock.\nThe first motion does nothing. The second catches. The third nearly snaps the wire.\nThen you stop trying by force. You only listen. Metal scrapes metal. Somewhere inside, a small tooth refuses to move.\nYour fingers steady. Your breathing slows.\nThat frightens you. A man who woke among the dead should not pick a lock this calmly.\nYou press once more.\nClick.\nThe lock gives. At the same instant, the crude lockpick snaps inside it. You pull out only a useless half, but the door is unlocked.';

  @override
  String get sceneOneUnlockDoorOutput =>
      'The key is cold and smaller than you expected.\nIt does not look like a key for a heavy door. More like a key for something that does not want to be noticed.\nYou put it in the lock. It enters without resistance. You turn it once - then a little more, deeper than an ordinary lock should allow.\nBehind the wood, something heavy shifts. Not only the latch. Some inner barrier.\nThe door unlocks.';

  @override
  String get sceneOneCallForHelpFirstOutput =>
      'You try to shout.\nOnly a rough sound comes out of your throat, dry and unrecognizable. As if it is not yours.\nThe second attempt is stronger. \"Heeey!\"\nNo one answers.';

  @override
  String get sceneOneCallForHelpRepeatOutput =>
      'You stop. You think you heard something. Outside. Or maybe you did not. In this kind of silence, it is hard to know the difference.';

  @override
  String get sceneOneWallCorpsePlaceholder =>
      'You kneel beside the body by the wall.\nThis leads to scene 2.';

  @override
  String get sceneOneDoorCorpsePlaceholder =>
      'You approach the body by the door.\nThis leads to scene 3.';

  @override
  String get sceneOneThirdCorpsePlaceholder =>
      'You crouch beside the body under the table.\nThis leads to scene 4.';

  @override
  String get sceneOneExitPlaceholder =>
      'You squeeze through the opening.\nThis leads to scene 5.';

  @override
  String get sceneTwoTitle => 'Scene 2 - The corpse by the wall';

  @override
  String get sceneTwoBody =>
      'The man by the wall died young.\nOr the sickness was merciful enough to leave him his face.\nHe lies on his side, one hand beneath his coat, the other across his stomach. As if he is guarding something even death failed to take from him. Dry foam clings to his lips. There is no ring on his finger. But the skin in one place says there used to be.';

  @override
  String get sceneTwoChoiceSearchCoat => 'Search the coat';

  @override
  String get sceneTwoChoiceReadLetter => 'Read the letter';

  @override
  String get sceneTwoChoiceSearchBoots => 'Search the boots';

  @override
  String get sceneTwoChoiceTakeKnife => 'Take the knife';

  @override
  String get sceneTwoChoiceSearchCorpseCarefully =>
      'Search the corpse more carefully';

  @override
  String get sceneTwoChoiceInspectDoorCorpse =>
      'Inspect the corpse by the door';

  @override
  String get sceneTwoChoiceLeaveBody => 'Leave the body';

  @override
  String get sceneTwoSearchCoatOutput =>
      'You slide your hand beneath the coat. The fabric is cold and stiff with dried damp.\nYour fingers find a folded paper.\nA letter. Opened many times.';

  @override
  String get sceneTwoReadLetterOutput =>
      'The letter says:\n\nDo not wait for me by the square. My husband locked the back door, and old Portforio watches through the window even when he sleeps.\nIf you are still alive when this passes, go to the dry creek. Where the stone splits, keep to the right until the old mill. Beyond it, the road bends toward the Valley.\nDo not come if you cough.\nDo not come if you stood in the line.';

  @override
  String get sceneTwoSearchBootsOutput =>
      'One of his boots is loose.\nWhen you pull it free, a short knife falls out. It is not military. It is not a kitchen knife either. It is too well hidden to be accidental.';

  @override
  String get sceneTwoTakeKnifeOutput =>
      'You put it away. It is cold and lighter than it looks.';

  @override
  String get sceneTwoSearchCorpseCarefullyOutput =>
      'You have to turn him over.\nThat sounds simple until you try. When you move him, the smell that rises from his clothes nearly knocks you down. You wait for it to pass, then continue.\nSomething slips from beneath his neck.\nYou pick it up from the stone. Half of a thin ring, broken through the middle. As if someone snapped off exactly one half and left with it. On the inner side, only one letter is carved.\nM.\nYou do not know whose it is. You do not know why it is here.\nBut as you hold it, you feel that it matters.';

  @override
  String get sceneTwoDoorCorpsePlaceholder =>
      'You approach the corpse by the door.\nThis leads to scene 3.';

  @override
  String get sceneThreeTitle => 'Scene 3 - The corpse by the door';

  @override
  String get sceneThreeBody =>
      'The second body sits beside the door.\nAt first glance, it looks as if he only leaned there to rest. His head has fallen onto his chest, one arm hangs at his side, the other reaches toward the lock.\nOnly when you come closer do you see how desperately he must have died.\nHis nails are broken. Short, furious scratches mark the wood in front of him. In one fist, he grips something so tightly that the skin around his fingers has dried in the same shape.\nHe was close to the door.\nToo close for that to be chance.';

  @override
  String get sceneThreeChoiceOpenHand => 'Open his hand';

  @override
  String get sceneThreeChoiceSearchBelt => 'Search the belt';

  @override
  String get sceneThreeChoiceInspectWire => 'Inspect the bent wire';

  @override
  String get sceneThreeChoiceInspectBottle => 'Inspect the bottle';

  @override
  String get sceneThreeChoiceDrinkPotion => 'Drink the potion';

  @override
  String get sceneThreeChoiceSavePotion => 'Save the potion';

  @override
  String get sceneThreeChoiceSpillPotion => 'Spill the potion';

  @override
  String get sceneThreeChoiceCraftBobbyPin => 'Craft a lockpick';

  @override
  String get sceneThreeChoiceLeaveBody => 'Leave the body';

  @override
  String get sceneThreeOpenHandOutput =>
      'His fingers are locked around something.\nYou try gently at first, but the dead body does not yield. You have to bend his fingers open one by one. The skin is cold. Dry.\nWhen you finally open his hand, something metal slips onto the stone.\nKeys.\nSeveral are plain iron, darkened by damp. One is smaller, thin, with a smear of wax near its tip. Another has a scrap of blue thread tied around its head.\nYou do not know which one opens the door.';

  @override
  String get sceneThreeSearchBeltOutput =>
      'At his belt is a thin leather pouch, tied on the inside. As if he did not want anyone to find it easily.\nInside you find a few small coins, a bent wire, a piece of dark wax, and a small glass bottle.\nThe bottle is sealed. It has no mark.\nThe liquid inside is thick and almost black. When you lift it toward the weak light, it does not gleam like water. It moves more like something alive that is sleeping.';

  @override
  String get sceneThreeInspectWireOutput =>
      'The wire is thin, but firm. One end is bent at an almost perfect angle.\nIt does not look like something that accidentally twisted inside a bag.';

  @override
  String get sceneThreeInspectBottleOutput =>
      'The bottle is small, enough for a few swallows. Wax seals the stopper, too roughly applied. As if someone closed it in a hurry.\nYou bring it near your nose. The smell is bitter. Herbal. Beneath it, you sense something metallic.\nYou do not know what it is.\nBut your body seems to recognize it.';

  @override
  String get sceneThreeDrinkPotionOutput =>
      'You scrape the wax away with your nail. The smell grows stronger as soon as the stopper moves.\nFor a moment, your stomach clenches so hard that you think you will vomit before you even swallow.\nBut your hand does not stop.\nYou drink.\nThe taste is worse than the smell. Bitter, metallic, thick - as if you swallowed earth soaked in blood. You close your eyes.\nFor a few moments, nothing.\nThen the room changes.\nYou are not healed. The weakness does not vanish. Your name does not return. But the walls stop swimming. Shadows separate. Stone gains edges. The air becomes cold instead of only heavy.\nAnd for the first time since waking, you feel that the world is standing still long enough for you to look at it.';

  @override
  String get sceneThreeSavePotionOutput =>
      'You do not drink. Not yet.\nYou close the bottle and put it away. The man beside you had keys and still did not get out. Maybe he also had a reason not to drink this.\nThe bottle remains heavy in your hand for several moments after you hide it.';

  @override
  String get sceneThreeSpillPotionOutput =>
      'You will not drink an unknown liquid found on a dead man.\nYou spill it onto the stone. The black liquid spreads slowly, thicker than it should. A bitter, herbal, metallic smell immediately fills the room.\nYou feel as if you have just thrown away something that belonged to you.\nYou do not like that thought.';

  @override
  String get sceneThreeCraftBobbyPinOutput =>
      'You set the short knife against the bent wire and work carefully, warming the wax between your fingers until it grips where the metal wants to slip.\nThe knife stays with you. The wax is still usable. The wire is not wire anymore.\nIt is crude, but it will serve as a lockpick.';

  @override
  String get sceneFourTitle => 'Scene 4 - The body under the table';

  @override
  String get sceneFourBody =>
      'You approach the overturned table. It did not fall by itself. The wood is scratched, and the angle at which it stands tells you someone dragged it desperately - trying to make a barricade, or a shield. The coarse cloth thrown over the body beneath the table was not arranged out of piety. It was tossed there in haste. In panic.\nWhen you pull it away, you uncover a woman. Her full breasts and curves are in a sharp, almost sickening contrast with the death that fills the room. A cynical thought crosses your mind - you cannot believe it took potion-sharpened senses for you to notice her. She is older than the other two, in her late thirties or early forties, though this sickness has a brutal habit of stealing years before it steals breath.\nShe wears neither a nun\'s habit nor the rags of an ordinary peasant woman. A cloth pouch is tied tightly around her waist. Her hands are stained with yellow and green juices - the last thing she touched was life from plants, not hands folded in prayer. There is no religious chain around her neck, but on her wrist she wears a rough thread with three specific knots. Something tells you it is not a simple ornament. It is a mark.';

  @override
  String get sceneFourChoiceInspectFace => 'Inspect her face';

  @override
  String get sceneFourChoiceInspectHands => 'Inspect her hands';

  @override
  String get sceneFourChoiceTakeCloth =>
      'Take the piece of cloth from her hand';

  @override
  String get sceneFourChoiceSearchPouch => 'Inspect the belt and pouch';

  @override
  String get sceneFourChoiceInspectPlainKey => 'Inspect the plain iron key';

  @override
  String get sceneFourChoiceInspectStrangeKey => 'Inspect the strange thin key';

  @override
  String get sceneFourChoiceApplyBandage => 'Apply the bandage';

  @override
  String get sceneFourChoiceInspectClayBox => 'Inspect the clay box';

  @override
  String get sceneFourChoiceLeaveBody => 'Leave the body';

  @override
  String get sceneFourInspectFaceOutput =>
      'Her eyes are half-open, dried and glassy. They do not look toward the door. They do not look at you either. Her dead, fixed stare is buried in the underside of the overturned table, as if until her last breath she was trying to hide from something already in the room.\nHer lips are pale, but clean. There is no bloody foam like on the poor soul by the wall. There is none of the black, corpse-blue staining around the nails like on the one by the door. Her death was different. Maybe slower. Maybe she simply fought longer before her heart gave out.';

  @override
  String get sceneFourInspectHandsOutput =>
      'You touch her hands. The flesh is horribly cold and stiff, but her hands tell a story. Beneath her nails there is no ordinary dirt. You see crumbled tree bark, dried leaves, and something dark and resinous that gives off a sharp herbal smell when you bring your fingers near your face.\nOn her fingertips you notice small, precise cuts. They were not made in a fight. They came from long, careful work with a small blade - cutting herbs and roots. Then you notice it: the index finger and thumb of her right hand are locked in a death spasm around a small piece of cloth.';

  @override
  String get sceneFourTakeClothOutput =>
      'The death grip is merciless. You have to force her fingers open, one by one, with the quiet cracking of joints. Unlike the man by the door, who clutched something only for himself, her grip feels different. As if with the last atoms of strength she wanted to leave a trace for someone who would come after her. Someone who would be too late.\nYou pull free a crumpled piece of cloth. Words are written on it with a burnt piece of charcoal. Trembling, broken, but crystal clear:\n\n“It is not the well. It is not the air. It begins where people come clean. -E.”\n\nA shiver runs down your spine. The sickness... perhaps it is not spreading by itself.';

  @override
  String get sceneFourSearchPouchOutput =>
      'The rough cloth pouch is tied around her waist. The knot is pulled so tight the cloth has bitten into itself. You draw the blade and cut the cord.\nYou shake the contents into your palm. Dry herbs. Pieces of unknown bark. A rusted needle and thread. A small wooden spoon. A heavy clay box bound with string.\nThen something soft falls under your fingers. A neatly rolled strip of boiled white cloth. A bandage. Your gaze immediately shifts to your bleeding side. This is long and clean enough to bind the cut savagely tight, stop the bleeding, and return movement to your body before the muscles fully cool and stiffen.\nAt the very bottom of the pouch, clinking with a muted sound, lie two keys. One is rough and scratched. The other is thin, dull black, and unnaturally light for its size.';

  @override
  String get sceneFourInspectPlainKeyOutput =>
      'You take the plain iron. The key is heavy, crudely forged, with traces of rust and mold in its grooves. This is a working key. Used a thousand times, probably for a cellar, a storeroom, or the church\'s auxiliary chambers.\nWhen you close your fist around it, you feel only cold, dead metal. Nothing more. In a room filled with madness and unknown poisons, the plainness of cold iron feels almost comforting.';

  @override
  String get sceneFourInspectStrangeKeyOutput =>
      'You touch the dark key. It does not feel like steel. No rust. No damp. Its surface is dull black and matte, as if the metal itself was born in darkness.\nOn the head of the key, a carved symbol is barely visible. So shallow you would have missed it if your thumb had not slid over it just right. Three short lines around an empty space. Or broken links. Or an unfinished eye. You do not know what it is.\nBut as your finger passes over the sign, your jaw tightens unconsciously until it hurts. Blood pounds in your ears. For one terrible, unreal moment, you think you hear a voice. Not words. A rhythm. The pulsing of an ancient oath, something your body instinctively remembers from some long-ago place, though your mind must not remember it.\nThen the pressure breaks. Vanishes. You are alone. You hold only a key in your hand and breathe too fast.';

  @override
  String get sceneFourApplyBandageOutput =>
      'You unroll the clean cloth and press it over the cut. For a moment the pain punches the air from your lungs, but you do not let go. You tighten the bandage as much as you can, roughly, almost savagely, until the blood stops sliding down your side.\nIt is not healing. Not even close. But your body falls apart less with every movement. You can breathe deeper. You can stand a little straighter.';

  @override
  String get sceneFourInspectClayBoxOutput =>
      'The box is small and rough, made of fired clay. The lid is not a true lid, but a piece of cloth tightened with string. When you remove it, you see a dark salve inside. Not black. Not completely. More green-brown, with yellow traces at the edge, like soil mixed with crushed herbs. The smell is strong. Bitter. Sharp. It is not the same as the potion by the man near the door.';

  @override
  String get sceneFourChoiceTakeThreeKnotThread =>
      'Take the thread with three knots';

  @override
  String get sceneFourTakeThreeKnotThreadOutput =>
      'You carefully remove the rough thread from her wrist. The three knots are uneven, as if tied by hands that knew exactly what they were promising. You do not know what the mark means, but you do not leave it in the room of the dead.';

  @override
  String get sceneFiveTitle => 'Scene 5 - The guard and the child';

  @override
  String get sceneFiveForcedBody =>
      'The shriek of wood breaking under your shoulder still echoes through the corridor. You made too much noise.\nColder air meets you outside the lower room, but brings no relief. It smells of damp stone, old straw, and the sharp sour sweat of a man who has not slept for days. You climb one step higher.\n“Do not come closer.”\nThe voice is male, hoarse, tense as a string about to snap. It is not speaking to you. You move into shadow and see them. A little girl sits against the wall, knees drawn to her chest. She can barely be ten, small and shrunken by terror. Before her stands a man in a leather vest with the faded mark of the village guard. He holds a knife. The blade is steady. But the man is trembling.\nOn the girl\'s fingers you see stains. Yellow, green, dark around the nails. The guard notices you. His eyes widen, and the knife jerks toward you.\n“Who are you?”';

  @override
  String get sceneFiveQuietBody =>
      'The door stays quieter behind you than it has any right to. Colder air meets you outside the lower room, but brings no relief. It smells of damp stone, old straw, and the sharp sour sweat of a man who has not slept for days. You climb one step higher.\n“Do not come closer.”\nThe voice is male, hoarse, tense as a string about to snap. It is not speaking to you. From the shadow you see a little girl against the wall, knees drawn to her chest. Before her stands a man in a leather vest with the faded mark of the village guard. He holds a knife. The blade is steady. But the man is trembling.\nOn the girl\'s fingers you see stains. Yellow, green, dark around the nails. He has not fully understood you in the dark yet. You have one moment before you become part of the scene.\nThe guard finally sees you. The knife jerks toward your chest.\n\"Who are you?\"';

  @override
  String get sceneFiveChoiceDontKnow => '“I do not know.”';

  @override
  String get sceneFiveChoiceWokeBelow => '“I woke up below.”';

  @override
  String get sceneFiveChoiceAskChildAction => '“What did the child do?”';

  @override
  String get sceneFiveChoiceDropKnife => '“Put the knife down.”';

  @override
  String get sceneFiveChoiceObserve => 'Stay silent and observe';

  @override
  String get sceneFiveChoiceAskWhatHappened => '“What happened?”';

  @override
  String get sceneFiveChoiceInspectChildHand => 'Look at the child\'s hand';

  @override
  String get sceneFiveChoiceProveOintment =>
      '“That is not sickness. It is salve.”';

  @override
  String get sceneFiveChoiceUncertainDisease =>
      '“It is not certain that it is sickness.”';

  @override
  String get sceneFiveChoiceShowHealerMessage => 'Show the healer\'s message';

  @override
  String get sceneFiveChoiceAskLine => '“Were you in the line?”';

  @override
  String get sceneFiveChoiceAskLineContents => 'Ask what was given in the line';

  @override
  String get sceneFiveChoiceMentionEleanor => 'Mention Eleanor';

  @override
  String get sceneFiveChoiceShowThread => 'Show the thread with three knots';

  @override
  String get sceneFiveChoiceDrawKnife => 'Draw the knife';

  @override
  String get sceneFiveChoiceLowerKnife => 'Lower the knife and keep talking';

  @override
  String get sceneFiveChoiceThreatenGuard => 'Threaten the guard';

  @override
  String get sceneFiveChoiceAttackGuard => 'Attack the guard';

  @override
  String get sceneFiveChoiceSpareGuard => 'Spare the guard';

  @override
  String get sceneFiveChoiceKillGuard => 'Kill the guard';

  @override
  String get sceneFiveChoiceTakeWeapon => 'Take his weapon and leave him';

  @override
  String get sceneFiveChoiceGivePotion => 'Give Una the dark potion';

  @override
  String get sceneFiveChoiceLetGuardKillChild => 'Let the guard kill the child';

  @override
  String get sceneFiveChoiceHelpGuard => 'Help the guard';

  @override
  String get sceneFiveChoiceTakeChildAndRun => 'Take the child and run';

  @override
  String get sceneFiveChoiceCalmGuard => 'Try to calm him';

  @override
  String get sceneFiveChoiceDuelGuard => 'Duel the guard';

  @override
  String get sceneFiveChoiceManipulateGuard =>
      'Convince him the sickness is already in him';

  @override
  String get sceneFiveChoiceTradeLoot => 'Trade loot for your life';

  @override
  String get sceneFiveChoiceAskUnaWhereToGo => 'Ask Una about the nearby roads';

  @override
  String get sceneFiveChoiceTravelWithUna => 'Take Una with you';

  @override
  String get sceneFiveChoiceLeaveUnaBehind => 'Leave Una behind';

  @override
  String get sceneFiveChoiceAskGuardWhereToGo =>
      'Ask what lies beyond the village';

  @override
  String get sceneFiveChoiceLeaveUnaWithGuard => 'Leave Una with the guard';

  @override
  String get sceneFiveChoiceLeaveAlone => 'Leave';

  @override
  String get sceneFiveChoiceLeave => 'Leave';

  @override
  String get sceneFiveDontKnowOutput =>
      'The words sound stupider when spoken aloud. The guard watches you for several moments. Then he laughs through his nose, short and dead.\n“You do not know?”\nThe knife does not move away from the child.\n“Lucky you.”\nThe girl looks at you for the first time. Not like salvation. More like the last thing to appear before the end.';

  @override
  String get sceneFiveWokeBelowOutput =>
      'The guard\'s face changes before he can keep it still.\n“In the lower room?”\nHe looks at your clothes. Your hands. The blood under your nails, if it is still visible.\n“They did not leave the living down there.”\nThe girl whispers:\n“Eleanor went down there.”\nThe guard snaps a look at her:\n“Quiet.”';

  @override
  String get sceneFiveAskChildActionOutput =>
      '“What did the child do?”\nThe guard looks at the girl.\n“Nothing yet.”\nFor a moment you think he will stop there.\nThen he says:\n“That is the problem.”\nThe girl shakes her head.\n“I am not sick.”\nHe says, “You showed your hand.”\nShe says, “It is from the salve.”\nHe says, “From the sickness.”\nShe says, “Eleanor put-”\nHe says, “Eleanor is dead.”\nThe child falls silent as if struck.\n“One child here, or the whole village out there. That is how you choose when there are no good people left.”';

  @override
  String get sceneFiveDropKnifeOutput =>
      '“Put the knife down.”\nThe guard laughs. Not because it is funny.\n“Orders sound better from a man who does not look like he just crawled out of a grave.”\nThe knife lifts a little.\nNot toward you.\nToward the child.\n“Stop. Not one step closer.”';

  @override
  String get sceneFiveObserveOutput =>
      'You say nothing.\nYou watch.\nThe guard is closer to the child than to you. If you run, you will be late - unless he hesitates.\nAnd he hesitates.\nYou can see it in his shoulder. In the way he holds the knife ready but has not used it.\nThe girl holds her left hand to her stomach. The dark stains are not everywhere. Most of them gather around a scratch on her wrist.\nThat is not how the dead below looked. Or at least you hope it is not.';

  @override
  String get sceneFiveAskWhatHappenedOutput =>
      '“What happened?”\nThe guard glances toward the stairs, as if the whole village still waits beyond them.\n“The same thing that happens everywhere when people realize no one is coming.”\nHis voice is flat, but his hand will not stay still.\n“First they coughed. Then they lied that it was nothing. Then they started falling.”';

  @override
  String get sceneFiveInspectChildHandOutput =>
      'You look at her hand.\nUna tries to hide it, but there is nowhere to hide.\nThere is a scratch on her wrist. Shallow, but ugly. Around it are dark stains. Yellowish at the edges, green-brown near the fingers.\nThe guard sees sickness.\nYou see a possibility.\nIf you saw Eleanor\'s salve, that possibility becomes sharper. The memory of the clay box. The bitter smell. A stain on your fingertip. Eleanor\'s hands.\nThe same colors.';

  @override
  String get sceneFiveProveOintmentHealerOutput =>
      '“That is not sickness.”\nThe guard looks at you as if insulted.\n“Do not play clever. I have seen what sickness does.”\n“I know what it looks like.”\nYou point to the girl\'s hand.\n“I saw the same stains on the woman below. On the healer. On her fingers. In her pouch there is a clay box with bitter, green-brown salve. Salve is put on wounds. That is why her fingers looked like that.”\nThe guard does not lower the knife. But for the first time he does not look at the child. He looks at the hand.\nUna slowly turns her wrist. Beneath the dark stain is a scratch.\nNot a rash.\nA wound.\n“I told you...”, she whispers.\nThe guard closes his eyes. What crosses his face is not relief. It looks more like a man whose excuse has just been taken away.';

  @override
  String get sceneFiveProveOintmentEleanorOutput =>
      '“That is not sickness.”\nThe guard looks at you as if insulted.\n“Do not play clever. I have seen what sickness does.”\n“I know what it looks like.”\nYou point to the girl\'s hand.\n“I saw the same stains on Eleanor. On her fingers. In her pouch there is a clay box with bitter, green-brown salve. Salve is put on wounds. That is why her fingers looked like that.”\nThe guard does not lower the knife. But for the first time he does not look at the child. He looks at the hand.\nUna slowly turns her wrist. Beneath the dark stain is a scratch.\nNot a rash.\nA wound.\n“I told you...”, she whispers.\nThe guard closes his eyes. What crosses his face is not relief. It looks more like a man whose excuse has just been taken away.';

  @override
  String get sceneFiveUncertainDiseaseOutput =>
      'The guard turns to you.\n“Not certain?”\nHis voice cracks.\n“Nothing is certain. The well was not certain. The church was not certain. People who ate at my table yesterday had black mouths this morning.”\nUna curls smaller.\nThe guard continues more quietly:\n“I cannot wait for certainty.”';

  @override
  String get sceneFiveShowHealerMessageOutput =>
      'You take the piece of cloth from your bag.\n“This was with the woman below. With the healer.”\nThe guard flinches, but does not come closer.\nYou read aloud:\n“It is not the well. It is not the air. It begins where people come clean.”\nThe words stay in the corridor longer than they should.\nThe guard swallows.\n“She wrote all kinds of things near the end.”\nBut the knife lowers by a finger. Only a finger. Enough to know he heard.';

  @override
  String get sceneFiveShowHealerMessageEleanorOutput =>
      'You take the piece of cloth from your bag.\n“This was with Eleanor.”\nThe guard flinches, but does not come closer.\nYou read aloud:\n“It is not the well. It is not the air. It begins where people come clean.”\nThe words stay in the corridor longer than they should.\nThe guard swallows.\n“She wrote all kinds of things near the end.”\nBut the knife lowers by a finger. Only a finger. Enough to know he heard.';

  @override
  String get sceneFiveAskLineOutput =>
      '“Were you in the line?”\nUna looks at you.\n“What line?”\nYou do not know why the sentence feels familiar.\nDo not come if you stood in the line.\n“In the church. In the square. Where people waited.”\nThe guard stiffens.\nUna shakes her head.\n“Eleanor would not let me. She said children should not stand there.”\nThe guard whispers:\n“She is lying.”\nBut he does not sound sure.';

  @override
  String get sceneFiveAskLineContentsOutput =>
      '“What was given in the line?”\nThe guard looks at you for too long.\n“Water. Bread. Blessing. Lies. Whatever is easiest for you to swallow.”\n“Who was there?”\n“Everyone.”\nThen he looks at the child.\n“Almost everyone.”\nUna says quietly:\n“Eleanor told me not to go.”\nThe guard\'s face twists.\nNot with anger.\nWith memory.';

  @override
  String get sceneFiveMentionEleanorOutput =>
      '“Eleanor was below.”\nThe guard does not answer at once.\nBut Una lifts her head.\n“You saw her?”\nYou do not know whether it is better to tell the truth.\n“I did.”\nUna swallows tears that never reached her eyes.\n“Is she...”\nShe cannot finish.\nThe guard finishes for her.\n“Dead.”\nUna folds inward as if the blow arrived late.\nThe guard does not look at her as he speaks.\n“I told her not to go down. I told her there was no one left to heal below.”\nHe stops.\n“She did not listen.”\nFor the first time, he does not sound angry. He sounds like a man who already lost that argument.\nUna whispers:\n“She helped me.”\nThe guard looks at her hand, then at the knife in his own.\n“She helped everyone.”\nThen, lower:\n“And that is why she ended below.”';

  @override
  String get sceneFiveShowThreadOutput =>
      'You take out the thread with three knots.\nUna sees it at once.\n“Where did you find that?”\nShe does not ask like someone who wants the object. She asks like someone afraid of the answer.\n“It was with the healer.”\nThe guard looks at the thread, and for the first time you see something in his eyes that is not fear.\nGuilt.\n“She wore it when she promised someone she would not give up.”';

  @override
  String get sceneFiveShowThreadEleanorOutput =>
      'You take out the thread with three knots.\nUna sees it at once.\n“Where did you find that?”\nShe does not ask like someone who wants the object. She asks like someone afraid of the answer.\n“It was with Eleanor.”\nThe guard looks at the thread, and for the first time you see something in his eyes that is not fear.\nGuilt.\n“She wore it when she promised someone she would not give up.”';

  @override
  String get sceneFiveDrawKnifeOutput =>
      'Your hand goes to the knife.\nNot entirely your decision.\nThe guard sees it.\nOf course he does. People who survive long enough to carry weapons always see hands.\n“Do not,” he says.\nIt is not a plea.\nA warning.\nUna stops crying.';

  @override
  String get sceneFiveLowerKnifeOutput =>
      'You slowly lower the knife. Not enough for him to forget it. Enough for the child to breathe again.\nThe guard does not lower his blade, but his eyes move from your hand to your face.\nThe conversation is not dead yet.';

  @override
  String get sceneFiveThreatenGuardOutput =>
      '“Move away from her.”\nThe guard looks at your knife.\nThen at your face.\nMaybe he sees sickness there. Maybe a man who does not know who he is.\nMaybe something worse - a man missing a reason to stop.\n“You would kill me for a child who could kill the village?”\n“Maybe.”\nThe word comes out easier than it should.\nThe guard moves half a step.\nNot because you convinced him. Because he believes you are empty enough to do it.';

  @override
  String get sceneFiveAttackGuardOutput =>
      'You do not wait any longer.\nYou go for him.\nThe guard reacts quickly, but tiredly. His first movement is soldierly. His second is sickly.\nThat is the difference.\nYou catch his knife arm. Both of you hit the wall. Pain cuts through your shoulder. He is weaker than he looks, but you are not as strong as you want to be.\nUna screams.\nIn the end the guard lies on the floor, disarmed.\nAlive.\nFor now.';

  @override
  String get sceneFiveSpareGuardOutput =>
      'You could finish him.\nHe knows it.\nUna knows it.\nInstead you shove the knife away from his hand.\n\"Do not get up.\"\nThe guard stays on the floor, breathing through his teeth.\nFor a moment you think he will argue. Then he looks at Una, at the knife, at the blood on his own sleeve, and something in him finally chooses shame over duty.\nHe crawls backward, gets his feet under him, and runs into the corridor without his weapon.\nThen there is only you and Una.';

  @override
  String get sceneFiveKillGuardOutput =>
      'You waste no words on argument. You move forward.\nThe blade enters smoothly, with the sick warm resistance that reminds you how soft the human body really is. The guard gives a short broken breath, as if he wanted to ask you something, then collapses into the straw. Your hand is warm with his blood.\nAs you wipe the knife on your shirt, you realize Una is not screaming. Not crying. That is what chills you. She sits in the corner and looks at you with absolute emptiness in her eyes. She has just learned the worst lesson of this place: savior and executioner can wear the same face.';

  @override
  String get sceneFiveTakeWeaponOutput =>
      'You kick his weapon away, then pick it up. The guard stays on the floor, folded around his own breath.\nYou do not kill him.\nYou do not help him.\nYou leave him with enough life to remember you could have chosen differently.\nHe understands the shape of the mercy. No knife, no authority, no child to threaten.\nHe scrambles up and runs before you can change your mind.\nThen there is only you and Una.';

  @override
  String get sceneFiveGivePotionOutput =>
      'You draw out the dark bottle. The liquid inside is heavy, opaque. The guard raises his blade at once, ready to spring.\n“What is that? What are you giving her?”\n“I do not know,” you answer honestly, fingers tightening around the cold glass.\nIt is the most honest answer you have.\n“Maybe medicine. Maybe poison.”\nUna looks at the bottle. In her eyes there is no fear of death, only the fever-bright pain of children who saw the end too early. Hope. She leans forward and swallows a few drops.\nThe first seconds are silence. Nothing. Then the child begins to cough, urgent and deep. The guard curses and steps to stab you, but Una raises a hand, fighting for air.\n“Wait... wait...”, she says.\nThe cough breaks, changes tone. Shallower. Less sharp. The girl breathes once, then again, cleaner than before. The shiver in her shoulders slowly stops.\nYou look at the bottle in your hand. Whatever is inside clearly has power over this body. But the knowledge brings you no peace.';

  @override
  String get sceneFiveLetGuardKillChildOutput =>
      'You do not move.\nThat is also a choice.\nJust do not make a sound while it happens.\nThe guard waits one more moment. Maybe he is giving you one last chance to stop him. Maybe he is giving himself one last chance to stop.\nThen he bends toward the child.\nYou do not look.\nBut you hear enough.\nWhen he straightens, his face is empty.\n“One child,” he says.\nYou do not know whether he speaks to you, himself, or God.\n“One child or the whole village out there.”';

  @override
  String get sceneFiveHelpGuardOutput =>
      '“You are right.”\nThe words come out calmer than you expected.\nThe guard looks at you as if you have just lifted part of the weight from his shoulders.\nUna immediately starts shaking her head.\n“I am not sick.”\nYou do not look at her for long.\nIf you look long enough, it may become harder.\nThe guard says:\n“Hold her.”\nAnd then you learn something about yourself: you can.\nAfterward the two of you stand in a silence that feels almost formal.\n\"It was mercy,\" he says.\nYou both know he needs you to agree.\n\"It was survival,\" you answer instead.\nThat helps him more. Mercy would require a clean soul. Survival only requires someone else to still be breathing.\nHe nods once, and some terrible fellowship passes between you.';

  @override
  String get sceneFiveTakeChildAndRunOutput =>
      'You do not try to convince him.\nYou do not try to win.\nYou only choose the moment when he looks at her hand instead of yours.\nYou move.\nYou grab Una by the shoulder and pull her toward you. The guard swings, but he is half a breath late.\nThat is all you have.\nHalf a breath.\nEnough to pass him.\nEnough for Una to scream.\nEnough for both of you to run into the corridor without a plan.\nBehind you the guard shouts:\n“Bring her back! If she crosses the road, the dead will follow her!”';

  @override
  String get sceneFiveCalmGuardOutput =>
      'The guard slowly lowers the knife.\nNot completely.\nBut enough for Una to breathe fully for the first time.\n\"I cannot let her go,\" he says.\n\"You can keep her alive,\" you answer.\nThat is not the same thing as freedom. Tonight it is enough.\nHe looks at Eleanor\'s salve in your hand. Then Una\'s scratch. Then the door of the lower room you came from.\n\"You were down there,\" he says.\n\"I was.\"\n\"And you came out.\"\nHe looks at Una for a long time, as if seeing a child again instead of a verdict.\n\"I will take her to the back storehouse,\" he says. \"No crowd. No line. No priest with clean hands. If she worsens, I will know. If she does not... then I will spend the rest of my life remembering this minute.\"\nUna does not forgive him. Not yet. But she stops shrinking from the knife.';

  @override
  String get sceneFiveGuardKillsYouOutput =>
      'You move too soon.\nThe guard has been afraid for days. Fear is faster than mercy.\nHis knife finds the weak place under your ribs before your hand can finish its promise. The corridor folds inward. Una screams once, very far away.\nThe stone rises toward your cheek. Cold air. The smell of straw. Then even those are gone.';

  @override
  String get sceneFiveTakeChildAndRunFailedOutput =>
      'You grab Una and run.\nFor three steps it almost works.\nThen your wounded side opens with heat and your leg folds under you. The guard catches you before the corridor can become escape. His blade comes down once, hard and certain.\nDarkness closes before Una\'s scream can become a name. It does not open again.';

  @override
  String get sceneFiveDuelGuardOutput =>
      'This time your body obeys.\nThe potion keeps the walls still. The bandage holds your side together. The knife in your hand is ugly, short, enough.\nThe guard attacks like a man who has already done the unforgivable and cannot bear a witness. You meet him in the narrow passage. Steel catches steel. Shoulder hits stone. Pain opens white and hot, but you stay standing.\nWhen it ends, he is on the floor and does not rise. The child is already dead. Victory has no clean place to stand.';

  @override
  String get sceneFiveCalmGuardFailedOutput =>
      'You try to slow the room with words.\n\"Listen to me. Think. She is a child.\"\nFor one heartbeat the guard does listen. That is what makes it worse. You see the man inside him reach for the world as it used to be.\nThen Una coughs.\nOnly once.\nThe guard breaks.\nBy the time you move, the decision has already crossed the space between them. When he turns back to you, the knife is red and his face is ruined.\n\"You should have stopped me,\" he says.\nThen his eyes sharpen.\n\"Now I have to stop you too.\"';

  @override
  String get sceneFiveManipulateGuardOutput =>
      'You look at the blood on his sleeve, then at the tremor in his jaw.\n\"It is already in you,\" you say.\nThe guard freezes.\n\"You touched her. You breathed beside her. You stood in the line with the others, did you not?\"\nHe says nothing. That is enough.\nYou lower your voice until it sounds almost kind.\n\"If you walk outside, you carry it with you. If you live, you become what you killed her to prevent.\"\nThe guard stares at his own hands. Whatever was holding him upright lets go. He turns the knife inward before courage can leave him.\nYou survive because you understood which fear was larger.';

  @override
  String get sceneFiveTradeLootOutput =>
      'You open your hand and offer what little the dead left you.\n\"Take it. Let me walk out. Tell yourself I was never here.\"\nThe guard looks at the payment with disgust, then hunger, then exhaustion.\n\"Go,\" he says. \"Before I remember what kind of man I am supposed to be.\"\nBehind him, the corridor is too quiet. Some bargains leave you alive and still cost too much.';

  @override
  String get sceneFiveAskUnaWhereToGoOutput =>
      '\"Where did Eleanor tell you to go?\"\nUna wipes her face with the back of her wrist. She notices the stains and hides the hand again.\n\"The old mill,\" she says. \"Follow the dry creek until the stones split, then keep right. Eleanor said people there still ask questions before they kill. Past the mill, the road goes down into the Valley.\"\nThat is not comfort. It is a direction.';

  @override
  String get sceneFiveTravelWithUnaOutput =>
      '\"Come with me.\"\nUna studies you like a door that might lock from either side.\n\"You do not know where you are going,\" she says.\n\"No.\"\nAfter a moment she stands anyway.\nSmall fingers catch the edge of your sleeve, not your hand. Trust, but not yet warmth. Together you leave the lower hall behind.';

  @override
  String get sceneFiveLeaveUnaBehindOutput =>
      'You crouch so she does not have to look up at another armed adult.\n\"Go to the dry creek. Stay off the road. If anyone asks, Eleanor sent you.\"\nUna waits for the rest. There is no rest.\n\"You are leaving me?\"\nThe answer is too heavy to dress as kindness.\n\"Yes.\"\nShe nods once, with a child\'s terrible practice at accepting what should not be acceptable, and slips into the dark alone.';

  @override
  String get sceneFiveAskGuardWhereToGoOutput =>
      '\"What lies outside?\"\nThe guard rubs a shaking hand over his mouth.\n\"Road is watched. Square is worse. If you have any sense left, take the dry creek behind the tannery. When the stones split, keep right. The old mill is safer. Not safe. Safer. Past it, the land drops toward the Valley.\"\nHe pulls a small leather token from his belt.\n\"Show this before you speak. It may buy you three breaths.\"';

  @override
  String get sceneFiveAskGuardWhereToGoChildDeadOutput =>
      '\"What lies outside?\"\nThe guard looks toward the body and answers because speaking is easier than looking.\n\"Road is watched. Square is worse. Take the dry creek behind the tannery. At the split, keep right. Old mill if you want people who still pretend rules matter. Beyond it, the Valley road begins.\"\nHe throws you a village token.\n\"Take it. I do not want anything from this place touching me.\"';

  @override
  String get sceneFiveLeaveUnaWithGuardOutput =>
      'You leave Una with the only person here still willing to be responsible for what happens next.\nThe guard moves his knife hand far from her before he kneels.\n\"I will not touch you,\" he tells her. \"Not unless you ask.\"\nUna does not answer.\nYou step into the colder corridor alone, carrying directions, doubt, and the sound of a child deciding whether survival is allowed to have witnesses.';

  @override
  String get sceneFiveLeaveAloneOutput =>
      'There is nothing more here that can be repaired by standing still.\nYou take the road the living mentioned and the dead could not. Behind you, the lower room, the guard, and the child become a single weight in the dark.\nAhead, the dry creek waits.';

  @override
  String get mpTravelTitle => 'Travelling - Leaving the village';

  @override
  String get mpTravelBody =>
      'The village loosens behind you in pieces: a roofline, a dead lantern, the last sour smell of smoke and sick straw.\nFor the first time since waking, no door holds you in place.\nThat does not make the world open. Only larger.\nThe dry creek gives you one useful direction: the old mill first. Beyond it, the Valley waits, and beyond the Valley, if the road holds, a larger village with real streets.';

  @override
  String get mpTravelChoiceMainRoad => 'Follow the main road';

  @override
  String get mpTravelChoiceDryCreek => 'Take the dry creek';

  @override
  String get mpTravelChoiceOldMill => 'Go to the old mill';

  @override
  String get mpTravelChoiceValley => 'Go toward the Valley';

  @override
  String get mpTravelMainRoadOutput =>
      'You choose the road because roads promise sense: wheel marks, old milestones, the idea that people once expected to arrive somewhere.\nIt is also the easiest path to watch.\nEvery step feels visible.';

  @override
  String get mpTravelDryCreekOutput =>
      'You leave the road and follow the dry creek bed. Stones shift under your boots. Thorn roots scratch at your ankles.\nNo cart could pass here. No crowd would choose it.\nThat is the first mercy the place has offered you.';

  @override
  String get mpTravelOldMillOutput =>
      'You turn toward the old mill because there is no longer any sense in scattering the road into maybes. If the guard or Una told the truth, someone there still asks questions before killing strangers.\nIt is not much.\nTonight, it is almost civilization.\nAfter the mill, the path narrows toward the Valley. Past the Valley, there should be a larger village, almost a small town, with walls, trade, and enough noise for one stranger to disappear.';

  @override
  String get mpTravelValleyOutput =>
      'You take the downward road toward the Valley.\nMaybe danger with a name is better than danger without one.\nOr maybe you are only tired of obeying people who survived by fearing everything.';

  @override
  String get sceneSixTitle => 'Scene 6 - The Old Mill';

  @override
  String get sceneSixBodyWithUna =>
      'The dry creek leads you out of the village like an old scar.\nNo water runs through it now. Only pale stones, cracked mud, and thin weeds that have learned to live without mercy. The further you walk, the quieter the village becomes behind you. Not safer. Only farther.\nThen you see the mill.\nIt stands crooked at the edge of the creek bed, half-sunk into the earth, its great wooden wheel frozen in place. Moss grows between its boards. One of the sails has broken loose and hangs like a torn wing. The whole building leans toward the water that is no longer there, as if still listening for a sound it has forgotten.\nA smell comes from inside.\nNot rot.\nFlour.\nOld grain. Damp wood. Bitter herbs drying somewhere in the dark.\nUna stops beside you. Her hand is hot when it brushes your sleeve.\n\"I do not like this place,\" she whispers.\nBefore you answer, a voice speaks from the mill door.\n\"You should not.\"\nAn old woman stands in the doorway with a short bow in her hand. She is not aiming it at you yet. That almost makes it worse. Her hair is grey and tied back with black thread. Around her neck hangs a small bone charm, polished from years of nervous fingers. Her eyes move from your face, to your hands, to the child.\nThen back to your face.\nThe old woman goes still.\n\"No,\" she says quietly.\nThe bow lowers by a finger.\nYou wait.\nShe looks at you as if your face has opened an old wound.\n\"You are dead.\"';

  @override
  String get sceneSixBodyAlone =>
      'The dry creek leads you out of the village like an old scar.\nNo water runs through it now. Only pale stones, cracked mud, and thin weeds that have learned to live without mercy. The further you walk, the quieter the village becomes behind you. Not safer. Only farther.\nThen you see the mill.\nIt stands crooked at the edge of the creek bed, half-sunk into the earth, its great wooden wheel frozen in place. Moss grows between its boards. One of the sails has broken loose and hangs like a torn wing. The whole building leans toward the water that is no longer there, as if still listening for a sound it has forgotten.\nA smell comes from inside.\nNot rot.\nFlour.\nOld grain. Damp wood. Bitter herbs drying somewhere in the dark.\nThe mill watches the empty creek bed like a patient predator.\nYou approach alone.\nBefore you reach the door, a voice cuts through the silence.\n\"You should not.\"\nAn old woman stands in the doorway with a short bow in her hand. She is not aiming it at you yet. That almost makes it worse. Her hair is grey and tied back with black thread. Around her neck hangs a small bone charm, polished from years of nervous fingers.\nHer eyes move over you carefully.\nYour face.\nYour hands.\nThe road behind you.\nThen back to your face.\nThe old woman goes still.\n\"No,\" she says quietly.\nThe bow lowers by a finger.\nYou wait.\nShe looks at you as if your face has opened an old wound.\n\"You are dead.\"';

  @override
  String get sceneSixChoiceReassureUna => 'Reassure Una';

  @override
  String get sceneSixChoiceHeardThatToday => '\"I have heard that today.\"';

  @override
  String get sceneSixChoiceAskFearMemory =>
      '\"What exactly are you afraid I will remember?\"';

  @override
  String get sceneSixChoiceWhoAreYou => '\"Who are you?\"';

  @override
  String get sceneSixChoiceKnewEleanor => '\"You knew Eleanor?\"';

  @override
  String get sceneSixChoiceShowThread =>
      'Show Mara the thread with three knots';

  @override
  String get sceneSixChoiceAskAboutSelf => '\"What do you know about me?\"';

  @override
  String get sceneSixChoiceWhySaveMe => '\"Why would she do that?\"';

  @override
  String get sceneSixChoiceAskSickness => 'Ask about the sickness';

  @override
  String get sceneSixChoiceSheChoseAnotherPath => '\"She chose another path.\"';

  @override
  String get sceneSixChoiceHelpMeHelpHer =>
      '\"Help me, and I may still help her.\"';

  @override
  String get sceneSixChoiceEnterMill => 'Enter the mill';

  @override
  String get sceneSixChoiceExitMill => 'Go back outside';

  @override
  String get sceneSixChoiceKillRatWithKnife =>
      'Kill the giant rat with the knife';

  @override
  String get sceneSixChoiceKillRatUnarmed =>
      'Kill the giant rat with your bare hands';

  @override
  String get sceneSixChoiceAskSoundBelow => 'Ask about the sound below';

  @override
  String get sceneSixChoiceAskForestWarning => 'Ask what waits behind the mill';

  @override
  String get sceneSixChoiceTakeFeverbark =>
      'Cut feverbark from under the wheel';

  @override
  String get sceneSixChoiceTakeSilverYarrow =>
      'Gather silver yarrow by the sluice';

  @override
  String get sceneSixChoiceBoilCleanCloth => 'Boil clean cloth in bitter water';

  @override
  String get sceneSixChoicePrepareRemedy => 'Prepare the bitter-water remedy';

  @override
  String get sceneSixChoiceFollowForestPath =>
      'Follow Eleanor\'s path behind the mill';

  @override
  String get sceneSixChoiceBackAwayFromBear => 'Back away from the bear slowly';

  @override
  String get sceneSixChoiceDriveOffBear =>
      'Draw the knife and drive the bear off';

  @override
  String get sceneSixChoiceInspectCaveMouth => 'Inspect the hidden cave mouth';

  @override
  String get sceneSixChoiceEnterCave => 'Enter the cave';

  @override
  String get sceneSixChoiceOpenCaveCache => 'Open the swollen cache';

  @override
  String get sceneSixChoiceLeaveForValley =>
      'Continue from the cave toward the Valley';

  @override
  String get sceneSixReassureUnaOutput =>
      'You lower your voice before the old woman can take the moment from you.\n\"Stay close. I am not leaving you here.\"\nUna does not answer, but her hand finds your sleeve again and holds it with more purpose than fear.';

  @override
  String get sceneSixHeardThatTodayOutput =>
      'The woman does not smile.\n\"Then people are getting braver with the truth.\"\nHer eyes narrow.\n\"You do not remember me.\"\nIt is not a question.\nYou say nothing.\nShe spits to the side, but not in anger. In fear.\n\"Of course you do not.\"';

  @override
  String get sceneSixFearMemoryUnlockedOutput =>
      'Something about her reaction feels wrong.\nShe is not afraid of what you are.\nShe is afraid of what you might remember.';

  @override
  String get sceneSixAskFearMemoryOutput =>
      'Mara\'s jaw tightens.\n\"The same thing that made Eleanor drag you here half-dead and beg me to hide you. The same thing that made men with church marks search the creek for three nights.\"\nShe looks toward the mill.\n\"Memory is not mercy. Not yours.\"';

  @override
  String get sceneSixWhoAreYouOutput =>
      '\"Mara,\" she says. \"Widow of the mill. Keeper of doors no one admits exist.\"\nShe lifts the bow again, but her arm has lost some certainty.\n\"And you were brought here once before. At night. Wrapped in a cloak. Bleeding through it.\"\nYou feel something tighten behind your eyes.\nNot a memory.\nThe shape of one.\n\"By whom?\"\nMara\'s mouth hardens.\n\"By Eleanor.\"';

  @override
  String get sceneSixMaraAsksWhereUnaOutput =>
      'Only then does Mara look past you to the empty creek road. Not like someone expecting company. Like someone counting who is missing.\n\"And where is Una?\"\nThe child\'s name in her mouth stops your next question.\n\"Eleanor told her to come to the mill if the fever started. She should have been with you.\"\nThe bow does not rise, but Mara\'s fingers tighten around it.\n\"Where is the child?\"';

  @override
  String get sceneSixKnewEleanorOutput =>
      'At the name, Mara\'s face changes.\nFor a moment she is not the woman with the bow. She is only old.\n\"Knew her?\" Mara says. \"That woman kicked my door open twice in one winter, stole my last clean bandage, called my soup disgusting, then came back three days later with salt because she said guilt tastes better when seasoned.\"\nMara looks at your clothes again.\n\"If Eleanor sent you here, she had a reason.\"\n\"She is dead,\" you say.\nMara closes her eyes.\nOnly once.\nWhen she opens them, they are harder.\n\"Then she had a reason and no time.\"';

  @override
  String get sceneSixUnaFeverOutput =>
      'Una sways.\nAt first you think she has only stumbled on loose stone. Then her knees fold.\nYou catch her before she hits the ground. Her skin burns.\nMara steps forward so quickly the bow nearly falls from her hand.\n\"Put her down. Gently.\"\nUna tries to speak, but coughs instead. The sound is small and wet. Too old for a child.\nMara pulls back Una\'s sleeve, studies the stained wrist, then presses a thumb beneath the girl\'s lower lip.\n\"Her lips have not blackened,\" she says. \"That means we still have time. Not much.\"\n\"Can you help her?\"\nMara looks toward the mill, then toward the dry creek.\n\"I can break the fever tonight. The rest will take days.\"\nShe points toward the back of the mill.\n\"Feverbark under the old wheel. Silver yarrow by the broken sluice. Clean cloth boiled in bitter water. If you have Eleanor\'s thread, keep it close.\"';

  @override
  String get sceneSixShowThreadOutput =>
      'You take out the thread.\nMara\'s breath catches before she can hide it.\n\"Where did you get that?\"\n\"Eleanor had it.\"\nMara does not reach for it. She only looks.\n\"Three knots,\" she says. \"One for the body. One for the blood. One for the name.\"\nYou look at her.\n\"What name?\"\nMara\'s eyes lift to yours.\n\"The one they took from you.\"\nThe silence after that is heavier than the mill.';

  @override
  String get sceneSixAskAboutSelfOutput =>
      'Mara laughs once.\nIt is not a kind sound.\n\"I know enough to be afraid.\"\n\"That is not an answer.\"\n\"No. It is the only answer that kept me alive.\"\nShe leans closer.\n\"Listen to me carefully. Eleanor did not drag strangers through winter mud. She did not hide dying men in my mill. And she did not beg.\"\nSomething cold moves through your chest.\n\"She begged for you.\"';

  @override
  String get sceneSixFragmentedMemoryOutput =>
      'You force yourself to focus on the feeling.\nFor a split second:\nBlood.\nSnow.\nA lantern.\nA woman shouting your name.\nThen it is gone.\nGain: Fragmented Memory.';

  @override
  String get sceneSixWhySaveMeOutput =>
      'Mara looks toward Una, or toward the empty road where the child should have been.\n\"Because some people are stupid enough to believe a soul can be saved after the world has already spent it.\"\nThen, quieter:\n\"And because you knew where the sickness began.\"';

  @override
  String get sceneSixAskSicknessOutput =>
      'Mara points through the open doorway. On the far wall of the mill, someone has scratched words into the wood.\nDO NOT DRINK WHAT HAS BEEN BLESSED.\n\"The village thought the church water would protect them,\" she says. \"People brought bottles. Bowls. Children cupped it in their hands.\"\nYou remember the cloth from below.\nIt is not the well.\nIt is not the air.\nIt begins where people come clean.';

  @override
  String get sceneSixSicknessHighAwarenessOutput =>
      'You notice newer scratches beneath the warning.\nSomeone tried to erase a name.\nOnly a few letters remain.\n\"...REN\"\nMara notices you staring.\nHer expression darkens.\n\"Eleanor came to the same conclusion.\"\n\"And then?\"\n\"And then she went back.\"\n\"For what?\"\nMara looks at you.\n\"For you.\"';

  @override
  String get sceneSixSheChoseAnotherPathOutput =>
      '\"She chose another path.\"\nMara\'s jaw tightens.\n\"Children do not choose paths,\" she says. \"Adults fail to keep them.\"\nThe words land harder than they should. Her bow lowers, but not completely.\n\"If you came to learn what is hunting these roads, ask. But do not dress what happened to that child as a choice.\"';

  @override
  String get sceneSixMissingUnaGuiltUnlockedOutput =>
      'For once, you let the guilt have its name.\n\"I should have stayed with her.\"\nMara lowers the bow after a long moment, but her face does not soften.\n\"If she still breathes, the fever will find her by nightfall. Remember that before the road teaches you how easy it is to become practical.\"';

  @override
  String get sceneSixHelpMeHelpHerOutput =>
      '\"Help me, and I may still help her.\"\nMara\'s eyes sharpen.\n\"There. That sounded like someone Eleanor would hate.\"\nShe studies you, then the empty road.\n\"But Eleanor helped you anyway. If Una still breathes, knowing what sickened this place may yet matter. Ask what you came to ask.\"';

  @override
  String get sceneSixEnterMillOutput =>
      'Mara stops at the threshold and turns to watch the road. You enter alone.\nThe inside of the mill is larger than it looked from outside. Beams vanish upward into flour-grey shadow. The grinding stone sits split in the center of the floor, circled with ash.\nA sack moves beside the old wheel.\nSomething tears through it and drops onto the boards: a rat nearly the size of a hound pup, hairless along its spine, its yellow teeth wet with grain paste. It does not flee. This place has fed it too well for fear.';

  @override
  String get sceneSixEnterMillWithUnaOutput =>
      'Mara kneels beside Una outside and waves you through the doorway.\n\"Find what we need. I will keep her breathing.\"\nYou enter alone.\nThe mill is larger inside than it looked from the road. Beams vanish upward into flour-grey shadow. The grinding stone sits split in the center of the floor, circled with ash.\nA sack moves beside the old wheel.\nSomething tears through it and drops onto the boards: a rat nearly the size of a hound pup, hairless along its spine, its yellow teeth wet with grain paste. It does not flee. This place has fed it too well for fear.';

  @override
  String get sceneSixReenterMillOutput =>
      'You step back into the flour-heavy dark. Mara remains outside. The mill has not changed while you were gone, but the boards answer your weight as if they remember it.';

  @override
  String get sceneSixKillRatWithKnifeOutput =>
      'The rat launches itself before you finish drawing the knife. Its weight strikes your shin and its teeth scrape leather. You pin it against the broken stone and drive the blade down once, then again.\nIt dies reluctantly. Blood and wet flour make a pale paste beneath it. The bite is shallow, but it burns.';

  @override
  String get sceneSixKillRatUnarmedOutput =>
      'The rat hits you low and fast. With no blade, you catch it behind the skull while its claws rake your forearms. Its teeth close through your sleeve and into flesh.\nYou smash it against the grinding stone until it stops moving. By then your hands are slick, your arms are torn, and every heartbeat pushes fire through the bite.';

  @override
  String get sceneSixExitMillOutput =>
      'You retreat through the doorway into cold air. Mara looks toward the blood on you, then toward the darkness behind you. She asks no question. If the rat still lives, you can hear it moving among the sacks.';

  @override
  String get sceneSixAskSoundBelowOutput =>
      'The old woman\'s face becomes unreadable.\n\"The mill ground grain for sixty years,\" she says. \"Then the village changed what it wanted ground.\"\n\"What does that mean?\"\n\"It means people are hungry in more ways than one.\"\nThe scrape comes again.\nCloser.';

  @override
  String get sceneSixSoundHighAwarenessOutput =>
      'You realize the sound is matching your breathing.\nExactly.\nMara notices your expression.\nFor the first time, she looks frightened.\nMara pushes the key into your hand.\n\"Go. And if the wheel starts turning, run before you understand why.\"';

  @override
  String get sceneSixAskForestWarningOutput =>
      '\"What waits behind the mill?\"\nMara listens to the question as if it has footsteps.\n\"A forest that remembers being larger,\" she says. \"A stone older than the road. A little cave where smugglers hid flour first, people later, and finally things no honest hand wanted near a hearth.\"\nShe tightens the thread around her wrist.\n\"If the brush goes quiet, do not be brave. Be elsewhere.\"';

  @override
  String get sceneSixTakeFeverbarkOutput =>
      'The old wheel does not turn when you step beneath it.\nThat almost disappoints you.\nFeverbark grows in the wet gap between wheel and stone, pale under the rind and warm where your knife opens it. The smell is sharp enough to sting your eyes.\nFrom below the boards, something scrapes once.\nNot close.\nNot far enough.\nYou cut only what Mara asked for.';

  @override
  String get sceneSixTakeSilverYarrowOutput =>
      'The broken sluice lies behind the mill, half buried in reeds and black mud.\nSilver yarrow grows where the water used to split. Its leaves are thin as fish bones, bright even under the dirt. When you pull it free, the roots come up red.\nYou look toward the creek bed.\nFor a moment you can almost hear water moving there.\nThen it is only wind.';

  @override
  String get sceneSixBoilCleanClothOutput =>
      'In the drawer Mara described, you find a strip of linen and a blackened iron pot. The bitter water darkens as it boils. Not brown. Not black. Something between, like an old bruise under skin.\nYou hold the cloth beneath the surface until the steam makes your eyes water. When you lift it, it is clean in a way that does not feel innocent.';

  @override
  String get sceneSixPrepareRemedyOutput =>
      'Outside, Mara crushes the feverbark with the back of a spoon, tears the yarrow by hand, then wraps both inside the boiled cloth.\nShe lowers the bundle into bitter water. The steam smells of bark, metal, and rain trapped in a closed room.\nUna opens her eyes when the bowl reaches her mouth. You help her drink. She coughs twice, then her breathing finds a slower rhythm. The fever retreats.\n\"The remedy is working,\" Mara says. \"She is not fully healed yet, but she will be. I need three days to draw the rest from her blood.\"\nMara pulls a blanket over Una\'s shoulders, then looks you straight in the eye.\n\"I will care for her. I will cure her completely, even if it is the last thing I do. You brought her this far. Let me carry her the rest of the way.\"\nYou crouch beside Una. Her fingers find your sleeve one last time.\n\"You are leaving?\"\n\"I have to.\"\nShe swallows, then nods with more courage than any child should need.\n\"Goodbye, then.\"\n\"Goodbye, Una.\"\nHer fingers release your sleeve. Mara gathers her close beneath the blanket. When you stand, you know Una will not continue down the road with you. You also know she is no longer alone, and that leaving her here is not abandoning her.';

  @override
  String get sceneSixFollowForestPathOutput =>
      'Behind the mill, you find the path Mara described. Once the wet brush closes behind you, her voice and the mill disappear together.\nThe forest is dense in the wrong way. Branches hang too low. Roots cross the mud like veins. Then the birds stop.\nA bear steps from behind a fallen alder. Old, broad, one ear torn away. Mud darkens its muzzle. It rises just enough to show you what running would invite, then drops onto all fours and blocks the path.';

  @override
  String get sceneSixBackAwayFromBearOutput =>
      'You lower your gaze and give the bear the path one careful step at a time. It follows for several paces, breathing hard enough to move the wet leaves.\nYou do not run. Eventually it turns toward the creek, and the forest begins making small sounds again. When you circle back, the standing stone waits beyond the alder.';

  @override
  String get sceneSixDriveOffBearOutput =>
      'You draw the knife and strike its spine against the standing stone. Metal rings through the trees.\nThe bear charges anyway. You hold until its breath reaches your face, then cut across the soft end of its muzzle and throw yourself aside. A paw catches your shoulder like a falling branch.\nThe bear bellows, shocked more than wounded, and crashes away through the brush. You remain standing. Barely. Beyond the torn branches, a standing stone waits.';

  @override
  String get sceneSixInspectCaveMouthOutput =>
      'Behind the standing stone, roots make a shadow too deep for the afternoon.\nYou crouch and find the opening.\nNot a cave made for songs.\nA narrow throat of earth, wet stone, and cold air breathing outward.\nA torn strip of grey cloth hangs from a root. On it, drawn in fading charcoal: a circle split by a line.\nThe same shape. Or close enough for your stomach to tighten.\nYou take the cloth because leaving it feels more dangerous.';

  @override
  String get sceneSixEnterCaveOutput =>
      'The cave scrapes your shoulders as you enter.\nInside, there is only enough room to bend, not enough to forget the weight of earth overhead. Soot stains one wall. Someone once lit a fire here, not for warmth. For waiting.\nIn the corner sits a swollen wooden cache. Its metal edges have gone green. The lid bears the same circle-and-line mark.\nYour head hurts before you remember recognizing it.';

  @override
  String get sceneSixOpenCaveCacheCleanOutput =>
      'The wire finds the old lock like it has been here before.\nThe click is small.\nIn the cave it sounds final.\nInside there is no treasure. Only things left for a day with no better choices: a short rusted sword, ugly leather-and-iron armor, and a coin with no king\'s face.\nOnly the divided circle.\nWhen you pick it up, the cold stays in your palm too long.';

  @override
  String get sceneSixOpenCaveCacheForcedOutput =>
      'The lock refuses you, so you make the wood answer instead.\nIt cracks loudly enough to make the cave hold its breath.\nInside there is no treasure. Only things left for a day with no better choices: a short rusted sword, ugly leather-and-iron armor, and a coin with no king\'s face.\nOnly the divided circle.\nYou may have broken the chest. You did not break what waited inside.';

  @override
  String get sceneSixLeaveForValleyOutput =>
      'Beyond the cave, the forest path slopes away from the mill and joins the road descending into the Valley. The trees thin. Wheel ruts return beneath your boots. Ahead, where the road begins to remember people, the lights of a roadside tavern wait in the dusk.';

  @override
  String get sceneSevenTitle => 'Scene 7 - The Roadside Tavern';

  @override
  String get sceneSevenBody =>
      'The tavern waits where the mill road begins to remember people.\nIt is not large. A low roof, smoke-stained beams, shutters swollen by rain. Outside, two carts lean in the mud like tired animals. Inside, warmth presses against you before welcome does.\nNo one stops talking when you enter.\nThat is almost a relief.\nNear the counter, three men in road-stained coats have trapped the tavernkeeper between laughter and work. One keeps moving her cups just out of reach. Another flicks copper coins into spilled ale and tells her to kneel if she wants payment. The third watches the room, smiling only when someone looks away.\nThe tavernkeeper\'s face is calm in the way a clenched fist is calm.\nBehind the hearth, a woman in a red shawl sits alone. Painted eyes. Tired hands. She is watching the door harder than anyone watches you.';

  @override
  String get sceneSevenChoiceDefendTavernkeeper =>
      'Stand up for the tavernkeeper';

  @override
  String get sceneSevenChoiceStayNeutral => 'Stay out of it and watch';

  @override
  String get sceneSevenChoiceJoinBullies => 'Join the men at the counter';

  @override
  String get sceneSevenChoiceSpeakWithJana =>
      'Speak with the woman in the red shawl';

  @override
  String get sceneSevenChoiceAcceptChildQuest => '\"I will find her.\"';

  @override
  String get sceneSevenChoiceAskReward => '\"What are you paying?\"';

  @override
  String get sceneSevenChoiceRefuseChildQuest => '\"I cannot help you.\"';

  @override
  String get sceneSevenChoiceSearchTavernYard => 'Search the tavern yard';

  @override
  String get sceneSevenChoiceAskBulliesAboutChild =>
      'Ask the men about the missing child';

  @override
  String get sceneSevenChoiceConfrontBullies =>
      'Confront the men at the charcoal shed';

  @override
  String get sceneSevenChoiceRescueChild => 'Get the child out';

  @override
  String get sceneSevenChoiceBetrayBullies =>
      'Betray the men and take the child';

  @override
  String get sceneSevenChoiceStayWithBullies => 'Keep your place with the men';

  @override
  String get sceneSevenChoiceReturnChildRefuseReward =>
      'Return the child and refuse payment';

  @override
  String get sceneSevenChoiceReturnChildTakeReward =>
      'Return the child and take the coin';

  @override
  String get sceneSevenChoiceDemandSexualPayment => 'Demand more than coin';

  @override
  String get sceneSevenChoiceBringMilaToJana => 'Take Mila back to Jana';

  @override
  String get sceneSevenChoiceSellMilaAfterRescue =>
      'Sell Mila back to Mali Radojica';

  @override
  String get sceneSevenChoiceKillMila => 'Make sure Mila tells no one';

  @override
  String get sceneSevenDefendTavernkeeperOutput =>
      'You step between the men and the counter before you decide whether that is wise.\nThe room thins around the movement.\n\"Pay her,\" you say.\nThe man with the coins looks you over. He sees the road on you. Maybe the mill. Maybe something worse.\nHis smile falters first.\nThe tavernkeeper does not thank you. Not yet. She only takes the coins while the men pretend they meant to leave anyway.\nWhen they pass, one brushes your shoulder.\n\"Road\'s narrow outside,\" he murmurs.\nA promise. Or an invitation.';

  @override
  String get sceneSevenStayNeutralOutput =>
      'You let the room keep its shape.\nThe men laugh. The tavernkeeper bends once, picks up the coins from the wet floor, and straightens without looking at anyone.\nIt is not courage.\nIt is practice.\nFrom the hearth, the woman in the red shawl watches you watch. Her expression says she has learned the price of neutral men.';

  @override
  String get sceneSevenJoinBulliesOutput =>
      'You laugh with them.\nIt comes easier than it should.\nThe man with the coins makes room for you at the counter. The tavernkeeper\'s eyes lift to yours, then lower. Not fear. Measurement.\n\"New road friend,\" one of the men says. \"Drink with us, then. We like people who understand how a room works.\"\nBehind the hearth, the woman in the red shawl goes very still.';

  @override
  String get sceneSevenSpeakWithJanaOutput =>
      'The woman in the red shawl lets you approach, but her hand stays near the small knife hidden under the table.\n\"Name\'s Jana,\" she says. \"If you want warmth, pay the tavernkeeper. If you want lies, ask the men by the counter. If you want me, come back when my daughter is home.\"\nThe last words almost break.\nAlmost.\n\"Her name is Mila. Seven years old. Brown hair. One front tooth missing. She was playing behind the stable before dusk. Then she was gone.\"\nJana places three silver bits on the table.\n\"That is what I have. Find her if she can still be found.\"';

  @override
  String get sceneSevenAcceptChildQuestOutput =>
      '\"I will find her.\"\nJana stares as if kindness is another kind of trick.\nThen she closes her fingers over the silver and pulls it back.\n\"Bring her to me breathing,\" she says. \"We can argue about debt after.\"';

  @override
  String get sceneSevenAskRewardOutput =>
      '\"What are you paying?\"\nJana\'s mouth tightens, but she pushes the three silver bits forward again.\n\"All I have that spends. I have other things men think they can price. Do not make me list them.\"\nThe shame in her voice is not hers. It belongs to everyone who taught her to expect the question.';

  @override
  String get sceneSevenRefuseChildQuestOutput =>
      '\"I cannot help you.\"\nJana nods once, as if she expected nothing else and hates herself for asking anyway.\n\"Then do not look sad about it,\" she says. \"Sad faces are for people who want credit without carrying weight.\"';

  @override
  String get sceneSevenSearchTavernYardOutput =>
      'The yard behind the tavern is mud, straw, and old wheel ruts.\nNear the stable door you find a child\'s footprint half-filled with rain. Beside it: ash from cheap pipe tobacco and a strip of blue ribbon snagged on a nail.\nA low shed squats beyond the carts, where charcoal is kept dry.\nFrom inside comes a tiny sound.\nNot a cry.\nThe effort of not crying.';

  @override
  String get sceneSevenAskBulliesAboutChildOutput =>
      'You drink with the men until their caution loosens.\nOne complains about the girl before he remembers she is not supposed to exist.\n\"Little rat saw the marked bottles,\" he mutters. \"Saw which cart took them. Mali Radojica says road buyers pay more for a quiet child than a dead witness.\"\nThe others go silent.\nThen they look at you.\nWaiting to see what kind of person they have invited in.';

  @override
  String get sceneSevenConfrontBulliesOutput =>
      'The charcoal shed smells of damp sacks and old smoke.\nMila is inside, bound with rope too large for her wrists. Her eyes find you first. She does not call out. Smart child.\nThe men block the doorway behind you.\n\"Not yours,\" one says.\nAnother taps the side of a crate with his boot. The wood bears a faint church mark.\nNow the motive is plain enough: the girl saw their trade. Blessed water, stolen bottles, names moved through mud. A witness small enough to sell and poor enough to disappear.';

  @override
  String get sceneSevenRescueChildOutput =>
      'You move before they finish deciding who should swing first.\nIt is not clean. A stool breaks. Someone\'s tooth hits the wall. Mila crawls under the sacks when you tell her to crawl, and when the last man drops to one knee you put yourself between him and the child.\n\"Run to the hearth,\" you tell her.\nThis time, she runs.';

  @override
  String get sceneSevenBetrayBulliesOutput =>
      'You smile like you are still one of them.\nThen you cut Mila\'s rope.\nFor one breath nobody understands the room.\nThat is enough.\nThe nearest man reaches for you; you use his own cup on his mouth. The second slips in the charcoal dust. The third decides loyalty is less useful than breathing and bolts through the side door.\nMila stares at you, shaking.\n\"Are you bad too?\" she asks.\nYou have no clean answer.\n\"Not tonight,\" you say.';

  @override
  String get sceneSevenStayWithBulliesOutput =>
      'You do not move toward the rope.\nThe child understands before the men do.\nThat is the worst of it.\nOne of them claps your shoulder.\n\"Knew you had sense.\"\nOutside, the tavern keeps talking. Inside, Mila stops looking at you.\nSomething in you becomes easier to carry because it has become smaller.';

  @override
  String get sceneSevenReturnChildRefuseRewardOutput =>
      'Jana sees Mila before the child reaches the room.\nThe sound she makes is not a word.\nMila crashes into her, and Jana folds around her so tightly it looks painful.\nWhen the silver appears in Jana\'s shaking hand, you close her fingers around it.\n\"Keep it.\"\nShe looks up, suspicious of mercy even now.\n\"Then what do you want?\"\nFor once, the answer costs you nothing.\n\"For her to sleep somewhere with a door that locks.\"';

  @override
  String get sceneSevenReturnChildTakeRewardOutput =>
      'Jana holds Mila with one arm and pays you with the other.\nThree silver bits. Warm from her palm.\n\"I said I would pay,\" she says.\nYou take them because promises are one of the few currencies this place still understands.\nMila watches the coins vanish into your hand and says nothing.';

  @override
  String get sceneSevenBringMilaToJanaOutput =>
      'Mila keeps one hand on your sleeve all the way back to the tavern. At the threshold she stops, not because she wants to run, but because hope has become another thing that might hurt.\nAcross the room Jana rises before anyone says her name.\nThere is still time to decide what kind of debt this becomes.';

  @override
  String get sceneSevenBringMilaToHideoutOutput =>
      'You do not take Mila through the front room.\n\"Tell your mother the buyer came early,\" you whisper. \"Tell her Mali Radojica will search the tavern first. She has to run now.\"\nMila understands the shape of danger faster than any child should.\nJana meets you behind the stable with a bundle already tied under her shawl. She does not waste breath asking whether the lie will hold.\n\"This way.\"\nHer hiding place is a cellar under a burned cooper\'s shed, low enough that everyone has to kneel before entering. Only there, with Mila wrapped in a blanket and the trapdoor barred above you, does Jana put the silver on an overturned crate.\n\"Debt first,\" she says. \"Then we decide whether morning finds us.\"';

  @override
  String get sceneSevenSellMilaAfterRescueOutput =>
      'You do not take Mila through the front room.\nMali Radojica waits near the side door as if he knew every road in you would eventually bend toward price.\n\"Changed your mind?\" he asks.\n\"Changed the cost.\"\nThe money he gives you is heavier than Jana\'s silver and colder than rain. Mila understands before anyone explains. That is the part that will follow you.\nLater, Jana asks whether you found anything.\nYou tell her the yard was empty, the tracks washed thin, the night too crowded with lies.\nShe believes the last part.';

  @override
  String get sceneSevenKillMilaOutput =>
      'You take Mila away from the light.\nThere are choices the world cannot misunderstand, even if nobody sees them happen. This is one of them.\nWhen you return, your hands are clean enough for a room that does not want to know things.\nJana stands before you before you reach the hearth.\n\"Did you find her?\"\nYou let the silence do some of the work, then shake your head.\n\"No.\"\nFor the next two roads, every rumor about a missing child will find your face before it finds your name.';

  @override
  String get sceneSevenDemandSexualPaymentOutput =>
      'You leave the silver between you.\n\"More than money,\" you say.\nJana goes still.\nShe is not surprised. That is worse.\nFor a moment, you see how tired a person can become before they stop calling every insult by its name.\n\"When she falls asleep,\" Jana says.\nThere is no tenderness in it. No desire. Only calculation and a door closing somewhere inside her.\nLater, when the room is dark and it ends without tenderness, you see the mark high on her thigh: a circle cut by a thin line.\nYour stomach turns.\nA fragment of memory opens.\nA red shawl on the floor. A woman\'s voice saying, \"Do not answer when it whispers.\"\nYour hand, younger or merely cleaner, draws the same divided circle in ash.\nThen the memory folds shut.\nJana does not ask what you saw.\nShe has already paid too much.';

  @override
  String get chapterSelectTitle => 'Chapter Select';

  @override
  String get backToMenuButton => 'Back to Menu';

  @override
  String get chapterMpCh1Title => 'Who am I?';

  @override
  String get chapterFpCh1Title => 'Golden Cage';

  @override
  String get tutorialTitle => 'Princess Mechanics Tutorial';

  @override
  String get tutorialDialogContent =>
      'Would you like to see a short tutorial to understand Princess Valeria\'s mind and court mechanics?';

  @override
  String get no => 'NO';

  @override
  String get yes => 'YES';

  @override
  String get captainOfTheGuard => 'Captain of the guard';

  @override
  String get captainValeriaComment =>
      'This is the Captain of the Guard. A stern man, completely bound by duty and custom... yet, there is something about the rigid way he holds his line that I secretively admire. I must be careful not to show it.';

  @override
  String get tutorialStep0 =>
      'Welcome. I am Princess Valeria. If you are to help me navigate the treacherous waters of this court and complete my campaign, you must first understand the rules I forced myself to play by.';

  @override
  String get tutorialStep1 =>
      'In my world, every choice you make ripples through the shadows. Every decision bears consequences—some will be clear and visible to your eyes, while others remain completely hidden, moving pieces on the board without your knowledge.';

  @override
  String get tutorialStep2 =>
      'Look at my core attributes. First is Poise (POI), my public mask and courtly composure. Guard it with your life. If my POI drops too low, my mask shatters, the court exposes my treason, and it is an absolute Game Over—forcing you to reload your last save.';

  @override
  String get tutorialStep3 =>
      'Then we have Individuality (IND), the measure of my free will, and Cunning (CUN), my sharpest weapon for strategic deceit. Keeping IND and CUN high is vital, as a high score in these attributes will unlock unique choices and hidden scenes that would otherwise remain closed to you.';

  @override
  String get tutorialStep4 =>
      'But remember the invisible threat: Suspicion (SIG). It is the court\'s silent metric of distrust. As SIG climbs higher, the nobility whispers, guards watch closer, and certain opportunities will vanish from your grasp. Do not let them peer behind my mask.';

  @override
  String get tutorialStep5 =>
      'I cannot break these chains alone. To light the sparks of a new dawn and tear down this old, decaying regime, I must interact with multiple key characters. To gain their allegiance, their Loyalty must pass a certain threshold; otherwise, they will refuse to stand by my side when the final hour of our rebellion strikes.';

  @override
  String get tutorialStep6 =>
      'However, you must be extremely careful. Whispering my radical ideas in public or reckless places will expose those who listen, directly altering the fate of these people and putting their lives in grave danger.';

  @override
  String get tutorialStep7 =>
      'Take the Captain of the Guard, for instance. A stern man, bound by duty. By exposing the court\'s corruption, his loyalty just shifted from 15% to 45%. Let us examine this change together.';

  @override
  String get tutorialStep8 =>
      'Look at the top right corner of your screen now. Follow the orange arrow and tap on the Journal icon to inspect my current stats and witness his progress. Click on any attribute in the journal to get more information.';

  @override
  String get princessValeria => 'Princess Valeria';

  @override
  String get openJournalTooltip => 'Open Journal';

  @override
  String get continueButton => 'CONTINUE';

  @override
  String get finishTutorialButton => 'FINISH TUTORIAL';

  @override
  String get tapJournalToContinue => 'TAP THE JOURNAL TO CONTINUE';

  @override
  String get backButton => 'BACK';

  @override
  String get openHere => 'OPEN HERE';

  @override
  String get closeButton => 'CLOSE';

  @override
  String get valeriasJournalTitle => 'Valeria\'s Journal';

  @override
  String get coreStatsTitle => 'Core Stats (Tap to inspect)';

  @override
  String get courtRelationshipsTitle => 'Key people';

  @override
  String get captainTitle => 'Captain of the Guard';

  @override
  String get captainFaction => 'Faction: Royalists (Doubtful)';

  @override
  String get captainLoyaltyLabel => 'Captain of the Guard (Loyalty)';

  @override
  String get attributeSubtitle => 'Attribute';

  @override
  String get statPoiName => 'Poise';

  @override
  String get statPoiDesc => 'Your public mask and courtly composure.';

  @override
  String get statIndName => 'Individuality';

  @override
  String get statIndDesc =>
      'The measure of your free will and personal identity.';

  @override
  String get statCunName => 'Cunning';

  @override
  String get statCunDesc =>
      'Your sharpest weapon for strategic deceit. Essential for manipulation.';

  @override
  String get statSigName => 'Suspicion';

  @override
  String get statSigDesc => 'The court\'s metric of distrust.';

  @override
  String get unknownCharacterDesc => 'I still haven\'t contacted this person.';

  @override
  String get prologueTitle => 'Prologue';

  @override
  String get prologueNarrative =>
      'Twenty-two years. That is how long I have lived within the rigid structure my ancestors built, a system now ruled by my father, King Roderick.\nTo my brother, Baldric, this kingdom is a birthright to be inherited and guarded. To my father, it is a chessboard. And today, I found out exactly which square I am supposed to occupy.\nA tactical marriage. An alliance sealed with my blood and bounded by a ring, designed to pacify the northern lords.\n\nThey think my education was a tool to make me a witty ornament for some lord\'s table. They do not realize that knowing how the clockwork functions only makes you realize how easily it can be crushed.\nI still remember the words of Lord Theron, my grandfather\'s brother, before the shadows claimed him when I was sixteen. Unlike the rest of my family, he believed that people were meant to choose their own paths, not have them chosen by kings, priests, and ancient traditions.\n\n\"Nothing is truly true, Valeria. They want us to wear our chains with pride. Not to question. Not to think. Only to obey, to live, and to die for their vision of peace.\nBow to no one, Valeria. Forge your own path, and let others forge theirs.\"\n\nThe court called him a madman. My father called him a threat. I called him the only man who dared to speak the truth.';

  @override
  String get prologueChoiceBegin => 'Begin the Journey';

  @override
  String get charCaptainName => 'Captain of the Guard';

  @override
  String get charCaptainDesc =>
      'A young captain of humble origins who earned his place through merit rather than blood. Honest, capable, and frustratingly difficult to understand, he is one of the few people at court who never seems impressed by royalty.';

  @override
  String get charBlacksmithName => 'Blacksmith\'s Son';

  @override
  String get charBlacksmithDesc =>
      'A revolutionary hiding in plain sight at the city furnaces. His hammer strikes for a different kind of justice.';

  @override
  String get charDoctorName => 'Royal Doctor';

  @override
  String get charDoctorDesc =>
      'The Emperor\'s personal physician. Beneath his healing elixirs lies an alchemical laboratory dedicated to a higher cause.';

  @override
  String get menuSupportDevs => 'Support Developers';

  @override
  String get menuSupportDesc =>
      'Hello! \n\nWe are two hobby developers who invest our free time into developing Scripta. The game is completely free, but if you want to support us and help us pay for servers (or at least coffee while coding late into the night), you can do so by watching a short ad.\n\nYour support means the world to us!';

  @override
  String get menuSupportTitle => 'Support Us!';

  @override
  String get menuSupportLater => 'Maybe later';

  @override
  String get menuSupportWatchAd => 'Watch Ad';

  @override
  String get menuSupportLoading => 'Loading Ad...';

  @override
  String get sceneSixSecondBearEncounterOutput =>
      'You return from the cave with someone else\'s iron on you and someone else\'s sign cold in your pocket.\n\nThe forest lets you go ten steps.\n\nThen it stops.\n\nThe birds fell silent in the same order as the first time. First the far ones. Then the closer ones. Then the leaves, as if they too know not to move.\n\nThe bear comes out of the reed without haste.\n\nOld, broad, without one ear. The mud on his muzzle dried into a dark mask. His look is not angry. That\'s worse. He looks at you like a thing that should have understood the limit once before.\n\nThis time there is no standing between you and the cave.\n\nIt stands between you and the return.';

  @override
  String get sceneSixChoiceKillBear => 'Attempt to kill the bear';

  @override
  String get sceneSixKillBearSuccessOutput =>
      'You don\'t think you\'re stronger than him.\n\nThat would be death.\n\nYou just think that this one day you\'re less broken than you should be.\n\nThe potion still keeps the world peaceful. A bandage keeps the hip closed. The armor from the cave reeks of damp and old blood, but takes the first hit instead of your skin. The short sword in the right hand is not pretty. The knife on the left is not fair. Nothing here calls for honesty.\n\nThe bear rushes.\n\nYou don\'t welcome him like a warrior. You welcome him like a man who has already learned that doors don\'t break where they are hardest.\n\nThe first blow brings you to your knees. The armor is dented. For a moment, your ribs forget how they spread. But you don\'t crack.\n\nWhen it rises above you, you see the old wound under the neck, the place where the hair no longer grows. You don\'t hit hard there.\n\nYou hit it right there.\n\nThe sword goes in short, too shallow. The knife finishes what the sword could not.\n\nThe bear roared so that the forest became only that sound for a moment. A paw goes past your face and cuts into the rock behind you. Don\'t miss it completely the second time. Blood filled your mouth.\n\nBut you stay inside, under him, where his power has no room.\n\nWhen it collapses, the earth moves.\n\nYou lie next to him for a long time.\n\nNot because you won.\n\nBut because the body is trying to decide whether it can survive the victory.\n\nWhen you finally get up, the forest starts breathing again.';

  @override
  String get sceneSixKillBearFailInjuredOutput =>
      'You act as if courage is the same as strength.\n\nThe bear teaches you the difference before you get to the second step.\n\nThe first shot doesn\'t seem fast. It just happens all of a sudden. Armor, if you have it, doesn\'t get to become a wall. A knife, if you hold it, does not become a threat. The body, which was already losing blood, was already breaking, was already being patched up by force, finally encountered something that does not negotiate.\n\nYou fly through wet bushes and hit a root. The world is out of your lungs.\n\nThe bear doesn\'t have to eat you.\n\nIt\'s enough to leave you like this.\n\nYou hear him leave, heavy and indifferent. Only then do you realize you\'re still breathing.\n\nThat is not mercy.\n\nThat\'s an insult.';

  @override
  String get sceneSixKillBearDeathOutput =>
      'The decision lasts longer than the fight.\n\nThe bear reaches you like a tree falling.\n\nThere is a moment in which you still believe that you will find an angle, a weakness, a miracle. Then a paw opens your shoulder and all those thoughts become someone else\'s.\n\nA stone.\n\nLeaves.\n\nWarm blood in cold mud.\n\nThe last thing you hear is not a roar.\n\nJust a forest that goes on without you.';

  @override
  String get sceneSixUseArmorAsBaitOutput =>
      'You remove the ugly armor from the cave slowly, without sudden movements.\n\nEvery belt you release sounds too loud.\n\nYou throw it aside, into the reeds where the mud still holds traces of animal fat and old smoke from the cave. Metal hits stone. The bear\'s head turned.\n\nNot because it tricked him.\n\nBut because it gave him a reason not to choose you right now.\n\nYou retreat while smelling someone else\'s iron, someone else\'s blood, someone else\'s mark. When you run, you only run when you know that the forest can hear you again.';

  @override
  String get sceneSevenBandAmbushOutput =>
      'They don\'t call you out.\n\nThat would be fairer than you deserve.\n\nYou just notice that the pub behind you has quieted down by one table. The door closes. The mud behind the building drowns out the sound of footsteps until there are three of them.\n\nMali Radojica is standing in front of you. Cabbage on the left. Radan on the right, close enough that he doesn\'t have to run.\n\n\"The road is narrow,\" says Mali Radojica. \"Remember? I told you.\"\n\nKele smiled and showed her palm.\n\n\"Give it a rattle. Then we\'ll talk about how brave you are.\"';

  @override
  String get sceneSevenTalkDownBandOutput =>
      '\"If this was only about my purse, Kele would have lifted it while I was drinking. You brought me outside because you want to know what I know.\"\n\nMali Radojica\'s eyes narrow.\n\nYou keep talking before Kele can enjoy the silence.\n\n\"A missing girl. Marked bottles. A dead man whose knife is walking around on my belt. Rob me and you learn nothing. Let me walk and maybe I become useful.\"\n\nRadan shifts his weight. Kele looks to Mali Radojica for permission to be stupid.\n\nMali Radojica does not give it.\n\n\"One more question about the girl,\" he says, \"and usefulness ends.\"\n\nThey let you pass because you have not frightened them. You have made yourself briefly more valuable unbroken.';

  @override
  String get sceneSevenLetBandSearchYouOutput =>
      'You raise your hands.\n\nKele enjoys it more than he should. His fingers go through your pockets, your belt, your shirt. He takes the money if he has it. He touched the strange key and immediately let go, as if bitten by metal.\n\n\"What is this?\"\n\n\"You don\'t know,\" Mali Radojica says quietly.\n\nKele listens to him. You remember that.\n\nThen he finds a knife.\n\nHis smile disappears.\n\nNot slowly.\n\nSuddenly.\n\n\"Mali Radojica.\"\n\nMali Radojica took it from his hand. He turned it toward the light from the back window of the inn. He ran his thumb over the scratch on the handle: three notches, then one shallower below them.\n\n\"Where did you find this?\" asks.\n\nRadan took a step closer.\n\nKele no longer looks like a man who wants to rob you.\n\nHe looks like a man who just found a grave.';

  @override
  String get sceneSevenKnifeTruthOutput =>
      '\"I found it with a dead man.\"\n\nKele hits you before Mali Radojica can raise his hand.\n\nNot strong enough to knock you down. Enough to fill your mouth with the taste of iron.\n\n\"The name,\" says Mali Radojica.\n\nYou don\'t know him.\n\nAnd that is the worst possible answer.\n\nIf you have half a ring, take it out slowly.\n\n\"He had this.\"\n\nMali Radojica\'s face didn\'t change, but his fingers tightened around the knife.\n\n\"M.\"\n\nKale spits in the mud.\n\n\"Milicia.\"\n\nThat\'s how the name first got a body.';

  @override
  String get sceneSevenShowLetterToBandOutput =>
      'You take out the letter.\n\n\"This was at his place.\"\n\nKele reaches out, but Mali Radojica rips it away from him before he crumples it. He reads slowly. His lips move at words that are not for road people.\n\nDon\'t come if you were fine.\n\n\"Fool,\" says Kele. His voice breaks halfway through. \"I told him not to go after her.\"\n\nMali Radojica folded the letter more carefully than you expected.\n\n\"If you killed him, you die tonight.\"\n\n\"If I had killed him, I wouldn\'t have given you this.\"\n\nThat\'s not proof.\n\nBut the doubt is strong enough to put the knife away.';

  @override
  String get sceneSevenLieBoughtKnifeOutput =>
      '\"I bought it.\"\n\nKele laughed.\n\n\"From whom?\"\n\nThere should be a name there.\n\nIt doesn\'t exist.\n\nMali Radojica watches you unblinkingly.\n\n\"Miliša didn\'t sell knives. He sold other people\'s keys, false stories and himself when he got bored. Never a knife.\"\n\nA lie stays between you like spilled oil.\n\nOne spark will be enough.';

  @override
  String get sceneSevenClaimKilledFriendOutput =>
      '\"I killed him.\"\n\nThat\'s not the answer.\n\nIt is a stone thrown into a well.\n\nKele goes first. Mali Radojica didn\'t stop him. Radan closed the space. Three do not attack as a guard. There is no duty in them. Just a habit.\n\nIf you wanted to see if they were afraid of you, you got an answer.\n\nNot enough.';

  @override
  String get sceneSevenShowStrangeKeyToBandOutput =>
      'You don\'t take out the knife.\n\nYou take out the dark key.\n\nIt looks silly for a moment. The key is not a weapon.\n\nThen Mali Radojica sees a sign.\n\nHe does not recognize him as a man who knows. He recognizes it as a dog that senses an old trap under the leaves.\n\n\"Put it away,\" he says.\n\nKele laughed, then stopped when she saw Mali Radojica\'s face.\n\n\"What is it?\"\n\nMali Radojica doesn\'t answer him.\n\nHe says to you:\n\n\"Some debts are not paid to people who wear such things.\"';

  @override
  String get sceneSevenBandKillsYouOutput =>
      'You try to find a sentence that will keep you alive.\n\nYou find only air.\n\nMali Radojica sighed, almost disappointed.\n\n\"You see,\" Keleu says, \"that\'s why you ask first, then you cut. Sometimes people really don\'t have anything useful.\"\n\nRadan grabs your shoulder.\n\nYou can\'t see the knife.\n\nYou just feel the world suddenly shrinking to a warm place under your ribs.\n\nThe inn is close. The light is near.\n\nNobody comes out.';

  @override
  String get sceneSevenStealBandBobbyPinOutput =>
      'Kele talks with her hands.\n\nThat is his weakness.\n\nEvery time he smiles, his coat opens up enough to see the inside seam. There, in a narrow strip of leather, is a thin piece of metal bent at a familiar angle.\n\nNot the same as yours.\n\nBetter.\n\nYou wait for him to throw a coin on the counter. Everyone looks where it falls.\n\nYour hand goes where no one is looking.\n\nThe package slides out of the tape like a bone from a boiled fish.\n\nKele continued to laugh for three more breaths.\n\nThen it stops.\n\nHe doesn\'t know why.\n\nYou know.';

  @override
  String get sceneSevenWinBobbyPinGamblingOutput =>
      'Kele doesn\'t have enough silver to pay off the bet.\n\nSo throw something else.\n\nA thin pack, scratched at the top, wrapped in a dirty strip of leather.\n\n\"It\'s worth more than money if you\'re locked up where you shouldn\'t be,\" he says.\n\nMali Radojica looked at him like he hated him for saying that out loud.\n\nYou throw.\n\nThe dice stop.\n\nThis time the room is not deceiving you.';

  @override
  String get sceneSevenAskJanaLastSeenOutput =>
      '\"When did you last see her?\" Jana answers too quickly. \"Behind the stable, near dusk. She wore a blue ribbon.\" She looks toward the bar. \"Children give strange names to what frightens them.\"';

  @override
  String get sceneSevenAskJanaHiddenTruthOutput =>
      '\"What have you not told me?\" Jana is silent. \"She saw the bottles: church wax, the mark of clean water, and something inside that they moved at night. Mila knows a lie when adults hurry to hide it.\"';

  @override
  String get sceneSevenTalkToTavernkeeperHelpedOutput =>
      'The tavernkeeper wipes the same patch of bar three times. Beneath her cloth is a map: stable, charcoal shed, well, side gate.\n\n\"The shed locks from outside. Kele carries a pick. Mali Radojica carries a key. Radan carries enough flesh that you may need neither if you drop him first.\"\n\nShe glances toward a crack below the counter.\n\n\"And if you think this ends with one child, you are still kinder than this room deserves. I keep a ledger because men like Mali Radojica always leave numbers before they leave bodies. Names, rooms, carts, debts. Enough to show there is a road behind them, not just three drunks at a bar.\"';

  @override
  String get sceneSevenTavernkeeperBiggerQuestIntroOutput =>
      '\"The child is one,\" the tavernkeeper says. \"Not a small thing - just not the first.\" The tavernkeeper pulls a thin ledger from a crack beneath the counter: names, debts, rooms paid for people who never slept in them, carts that left without cargo. \"Rescue the girl and Mali Radojica calls it a misunderstanding. Take this ledger and the marked bottles too, and he must run or kill in front of witnesses. That is when men like him make mistakes.\"';

  @override
  String get sceneSevenInspectBlueRibbonOutput =>
      'The blue ribbon is caught on a nail too high for a child to have left by accident. Someone took it from her hair and left it where a desperate mother might find it in the mud.';

  @override
  String get sceneSevenInspectPipeAshOutput =>
      'The ash is too fine and grey for the hearth: cheap pipe tobacco mixed with something sweet. Kele\'s sleeve carries the same smell.';

  @override
  String get sceneSevenInspectCartTracksOutput =>
      'The ruts are not deep enough for a full load. The cart arrived heavy and left lighter - or arrived empty and carried away something small. A child, perhaps. Or a crate of bottles.';

  @override
  String get sceneSevenSearchStableOutput =>
      'Behind a broken saddle are three shallow scratches. Beneath them, one crooked word has been pressed into the wood: MOTHER. The letters are crooked. But they are alive.';

  @override
  String get sceneSevenUnlockCoalShedWithBobbyPinOutput =>
      'The pick enters the lock like a needle into an old wound. Someone changed this lock recently - not to guard coal. Coal does not run. The third pin yields with a quiet click. Behind the door, someone holds their breath.';

  @override
  String get sceneSevenUnlockCoalShedWithTavernKeyOutput =>
      'The tavernkeeper\'s key does not turn smoothly. The lock is not hers, but the old door remembers old authority. With enough pressure, it catches and opens what it was never meant to open.';

  @override
  String get sceneSevenForceCoalShedDoorOutput =>
      'You put your shoulder to the door. The dry wood will give, but everyone in the tavern will hear it.';

  @override
  String get sceneSevenFindMilaExtendedOutput =>
      'Mila sits behind the coal sacks, bound with rope too large for her wrists but tight enough to redden the skin. She does not cry. Children stop crying when they learn sound cannot change adults. When she sees you, she asks only: \"Does Mama know I did not run away?\"';

  @override
  String get sceneSevenAskMilaWhatSheSawOutput =>
      '\"What did you see?\" Mila looks toward the door, then whispers: \"Blessing bottles. But priests were not carrying them. One man had clean boots.\" The words stay with you. Somehow memory knows their order better than you.';

  @override
  String get sceneSevenRescueMilaFightExtendedOutput =>
      'You don\'t wait for the door to open all the way.\n\nKele entered first, with a smile ready. His smile disappears as his forehead hits the edge of the shelf.\n\nRadan comes second. There is no nice solution for him. Just ugly fast enough. Hit the sacks, the coal explodes into a black cloud, Mila disappears behind the cough and dust.\n\n\"Down!\" you shout.\n\nThis time the child obeys before he understands.\n\nMali Radojica stays at the door.\n\nOf course the leader remains where it can be decided whether the fight is worth losing.\n\n\"Because of someone else\'s child?\" asks.\n\nYou don\'t answer.\n\nThat\'s the answer that offends him the most.';

  @override
  String get sceneSevenRescueMilaStealthOutput =>
      'The door swung open without a sound big enough to be an event.\n\nMila sees you and immediately puts both hands over her mouth.\n\nSmart kid.\n\nYou cut the rope slowly, fiber by fiber, so that it does not break suddenly. Outside, Kele tells a story about a man who sold himself boots. Everyone laughs.\n\nThat laugh covers you.\n\nYou lead Mila behind the wood, under the window, through the passage that the innkeeper showed you with her finger on the bar.\n\nIt\'s only when the inn closes the door behind you that Mila begins to tremble.';

  @override
  String get sceneSevenRescueMilaDeceptionOutput =>
      '\"The buyer has arrived,\" you say.\n\nMali Radojica looks at you long enough for you to understand he will kill you if you blink wrong.\n\n\"Which buyer?\"\n\n\"Clean boots. Standing stone. He said he will not pay for goods touched by drunk hands.\"\n\nKele curses.\n\nRadan looks at his boots as if they have just accused him.\n\nMali Radojica does not quite believe it.\n\nBut enough people in the room know enough pieces of the story for the lie to gain legs.\n\n\"Where?\"\n\nYou point to the wrong exit.\n\nWhen they go to check, you have less than a minute.\n\nYou cut Mila loose and whisper before she can run: \"Do not go to the hearth. Tell Jana the tavern is lost. She has to take you and flee.\"';

  @override
  String get sceneSevenPayBandForMilaOutput =>
      '\"Name the price,\" you say.\n\nMali Radojica names too much on purpose.\n\nSo you empty yourself of everything that made the road feel survivable: the small coins, the thin ring, the strange coin with no king\'s face, the rusted sword, the ugly armor dragged out of the cave like a bad omen.\n\nKele laughs until he realizes Mali Radojica is counting.\n\n\"All that for one child?\"\n\n\"All that for one witness you no longer have to feed, hide, or sell before dawn,\" you say.\n\nMali Radojica studies the pile, then Mila.\n\n\"Take her. If she speaks, I collect twice.\"\n\nYou cut the rope with hands that feel suddenly light and useless.';

  @override
  String get sceneSevenSellMilaToBandOutput =>
      '\"The child is a problem,\" you say. \"A witness who can still become a corpse.\"\n\nMila stops breathing for one small second.\n\nMali Radojica looks at you as if he has finally found the door inside your face.\n\n\"Are you threatening us or offering?\"\n\n\"Both. Pay me, and she stays useful to you. Refuse, and nobody owns what she saw.\"\n\nKele\'s smile fades. Even he understands the shape of that sentence.\n\nMali Radojica pays because men like him prefer buying a sin to sharing control of it.\n\nWhen Jana later asks whether you found her daughter, you say the tracks ended in rain.';

  @override
  String get sceneSevenBandQuestIntroOutput =>
      'Mali Radojica does not celebrate when he realizes you will help the child.\n\nThat makes him more dangerous.\n\nPeople who enjoy evil often make mistakes out of excitement. Mali Radojica just counts.\n\n\"Good,\" he says. \"Then maybe you are not sentimental. Maybe you only want to know who pays better.\"\n\nKele hands you a cup.\n\n\"We have work.\"\n\nRadan closes the tavern door with his shoulder.\n\nNot suddenly.\n\nJust enough to let you know the choice has already become smaller.\n\nMali Radojica continues:\n\n\"The girl saw the load. The tavernkeeper has a ledger. Jana has a mouth. You have the face of a man who came out of a village where people no longer check graves.\"\n\nHe leans closer.\n\n\"Faces like that get paid.\"';

  @override
  String get sceneSevenBandQuestCommitOutput =>
      '\"What do I get?\"\n\nMali Radojica smiles for the first time since you\'ve known him.\n\n\"There. That\'s a grown man\'s question.\"\n\nHe took out a small leather roll: two silver coins, a paklc, a piece of wax with a church seal, and a wooden token with a road sign engraved on it.\n\n\"Money for now. Tools for tonight. And a sign that our men don\'t skin you before they ask who you are.\"\n\nKele raised his glass.\n\n\"For a new friend.\"\n\nThe innkeeper at the other end of the room turned her head.\n\nYou can\'t see her face.\n\nMaybe it\'s better.';

  @override
  String get sceneSevenBandQuestDoubleAgentOutput =>
      'You take the glass.\n\nYou don\'t drink right away.\n\nMali Radojica notices this but says nothing.\n\n\"Good,\" you say. \"Show me the load.\"\n\nKele laughed. Radan lost interest. Mali Radojica stays on you for another moment.\n\nMaybe he knows.\n\nMaybe he\'s just been living with traitors long enough that every face looks like a future problem.\n\nBut the door opened.\n\nAnd behind the door is the road to Mila.';

  @override
  String get sceneSevenDoubleAgentRescueMilaOutput =>
      'They bring you to Mila because they think you are already bought.\n\nThat is the only reason this works.\n\nMali Radojica turns to check the crates. Kele watches your hands, not the child. Radan blocks the door because blocking doors is the part of thinking he understands.\n\nYou make the betrayal look like obedience: lift one marked bottle, let it slip, and when Kele curses at the spill you cut Mila\'s rope behind the sack line.\n\n\"Side gate,\" you whisper. \"No hearth. No front room. Run when I move.\"\n\nThen you move.\n\nNot heroically. Not cleanly. Just early enough that their plan becomes one breath slower than yours.';

  @override
  String get sceneSevenRobEveryoneOutput =>
      'In chaos, it is easiest to be a principled person.\n\nThe second easiest choice is to be faster than everyone else.\n\nYou take the gang roll. You take the innkeeper\'s book. From the coal mine you take what rattles and what opens locks.\n\nYou leave Mila where she is still breathing.\n\nYou leave Jana where she still believes that someone can return.\n\nMali Radojica will think he\'s been betrayed by the innkeeper. The innkeeper will think that Jana has spoken. Jana will only know that the door did not open.\n\nAs you take the last road, you realize that your bag is heavier.\n\nAnd you are lighter.\n\nIt is a sign that you lost something that had no weight.';

  @override
  String get sceneSevenHandMilaToBuyerOutput =>
      'The customer does not look like a monster.\n\nThat\'s the worst.\n\nHis boots are clean. Nails neat. The coat is dry even though the rain is still falling on the roof of the coal mine. When he looks at Mila, he doesn\'t look at the child.\n\nHe looks at a problem that changes hands.\n\nMali Radojica received the money.\n\nKele doesn\'t talk.\n\nRadan holds the door.\n\nMila only looks at you once.\n\nDon\'t beg.\n\nShe had already learned that requests ask for people, and there aren\'t enough of them in this room.\n\nCustomer says:\n\n\"Smart. Witnesses are expensive while they live.\"\n\nThen you realize that you will never know if it was a compliment or a threat.';

  @override
  String get sceneSevenTavernkeeperAfterHumiliationOutput =>
      'The innkeeper only looks at you when the men are far enough away that they can pretend they weren\'t listening.\n\n\"Do you need a room?\" asks.\n\nHer voice is flat.\n\n\"Information.\"\n\n\"Then you\'ve already paid the wrong people.\"\n\nHe turns to leave, then stops.\n\n\"But maybe that\'s why you\'re useful.\"\n\nHe looked at Jana in the red scarf, then at the back door.\n\n\"Her child saw something. The gang wants him gone. I want to know what he saw before they sell him, bury him, or bring him back scared enough to keep quiet.\"\n\n\"Why should I help you?\"\n\n\"I wouldn\'t.\"\n\nHer eyes finally returned to yours.\n\n\"You would help yourself to find out why people with church wax pay street dogs.\"';

  @override
  String get sceneSevenDemandIntimatePaymentExpandedOutput =>
      'You leave the silver between you.\n\n\"More than money.\"\n\nJana stiffens.\n\nShe is not surprised.\n\nThat is worse.\n\nSurprise would mean the world had not yet managed to teach her every way in which help becomes a debt. Instead, she merely lowers her gaze to Mila, asleep and curled beside the hearth, one hand clutching Jana\'s shawl like a rope leading back from a nightmare.\n\n\"When she is sleeping more deeply,\" Jana says.\n\nThere is no invitation in it.\n\nOnly an inner door closing.\n\nLater, the room above the tavern smells of smoke, wet wool, and cheap soap. The candle burns low, making the shadows move across the walls like people who do not wish to be seen. Jana removes the red shawl last, not because she needs it, but because it is the only part of her that still resembles a choice.\n\nShe does not say much.\n\nNeither do you.\n\nThere are moments when the body tries to speak louder than conscience. Warmth, closeness, breath breaking against a neck, fingers seeking purchase in something that is not tenderness. All of it is real, and that is precisely why it cannot become comfort.\n\nTenderness does not come. Not in any way that might save something. There is only a rhythm, faster and harsher, as if both of you were trying to escape your own skin and finding only someone else\'s.\n\nThen, at the moment when the body tries to drown thought, you see the mark.\n\nHigh on her hip, half hidden by an old scar and the edge of the cloth: a circle cut by a thin line.\n\nIt is not decoration.\n\nIt is not an accident.\n\nThe world sharpens so suddenly that your stomach turns.\n\nPhysical sensation and psychic shock collide in the same millisecond. Your body seizes in a brutal spasm, but your mind does not follow it. Your mind remains nailed to the mark.\n\nAt the exact moment when the breached dam of forgetting breaks and cold memories begin to force themselves into your consciousness, your body answers with a breach of its own - blind, animal, humiliatingly alive.\n\nTwo eruptions in the same breath: while the dreadful oath of your order echoes through your head, you empty yourself convulsively into her flesh, stretched between absolute terror and raw ecstasy.\n\nThe flashback does not arrive as an image.\n\nIt arrives as a command.\n\nThe red shawl on the floor.\n\nAsh in a shallow bowl.\n\nA woman\'s voice, younger than Jana\'s but carrying the same weariness in its bones:\n\n\"Do not answer when it whispers.\"\n\nYour hand draws the divided circle in the ash. Not like someone learning the sign. Like someone repeating it for the thousandth time.\n\nAnother hand - not yours, or perhaps it is - closes your fist over the ash.\n\n\"If you remember too soon, they will take you back.\"\n\nThen the memory breaks.\n\nThe room returns.\n\nJana watches you without asking. That is the worst of it. Not because she fails to see that you have changed, but because she has learned that men often bring their ghosts into her bed and leave them beside her in silence.\n\nAfterward, clarity comes cold.\n\nNot as guilt. Guilt is too human.\n\nThis is an emptiness in which you suddenly see the order of things: the mark on the key, the mark on the cloth by the cave, the mark on her skin. Someone did not merely pass through these places. Someone marked them with people.\n\nAnd you may have been one of them.\n\nJana pulls the shawl back over her shoulder.\n\n\"I have seen that expression before,\" she says.\n\n\"Where?\"\n\n\"On people who realize this is not the first time they have done something they hate.\"';

  @override
  String get sceneSevenDemandIntimatePaymentHideoutOutput =>
      'The hiding place makes every sound smaller.\n\nMila sleeps behind a stack of barrel hoops with Jana\'s shawl under her cheek. The silver waits on the crate between you.\n\n\"More than money,\" you say.\n\nJana looks toward the trapdoor first, then toward her daughter, as if measuring which danger can still be survived.\n\n\"Not here,\" she says. \"Not where she can wake and learn another price.\"\n\nThere is a curtained recess beyond the old press. No bed. Only blankets, dust, and the low scrape of rain above the burned shed.\n\nNothing about it feels like victory. When it is over, Jana lies still until your breathing changes, then touches the mark high on her hip as if she knew your eyes would find it.\n\nA circle cut by a line.\n\nThe flashback opens in the dark under the road, softer in shape and worse in meaning: red shawl, ash in a shallow bowl, a voice warning you not to answer when it whispers.\n\nJana does not ask what you remembered.\n\nIn this place, debts are settled quietly because noise is how the road finds people.';

  @override
  String get sceneSevenJanaConsensualIntimacyOutput =>
      'You are not asking for anything.\n\nThat\'s why Jana later finds you while the inn is sleeping.\n\n\"I can\'t sleep,\" he says.\n\n\"Me neither.\"\n\n\"I didn\'t ask for help.\"\n\n\"I know.\"\n\nHe stands at the door long enough for you both to change the meaning of the moment. When he comes in, he doesn\'t close the door right away. She only does that when she sees that you\'re not moving towards her like a man who thinks he\'s owed something.\n\nThe closeness that comes after is not pure.\n\nNothing is clean tonight.\n\nBut it\'s not a calculation. It\'s not a prize. Not the price for a child breathing under a blanket in the next room. These are two grown people who try for a short time not to be just what the world has done to them.\n\nLater, as the candle falls lower, you see a mark on her hip.\n\nA circle cut by a line.\n\nYour breath stops.\n\nJana felt it.\n\n\"You know him,\" he says.\n\nHe doesn\'t ask.\n\nThe flashback opens softer than last time, but deeper.\n\nRed scarf. Ashes. A voice that says whispers are not answered. Your hand draws a sign, then erases it before anyone enters.\n\nWhen you return to the room, Jana is sitting next to you and looking at the floor.\n\n\"I didn\'t choose him,\" she says.\n\n\"Who gave it to you?\"\n\n\"People who thought that the body remembers more easily than the tongue.\"';

  @override
  String get sceneSevenJanaConsensualHideoutOutput =>
      'You ask for nothing.\n\nThat is why Jana finds you later in the far corner of the cellar, after Mila has finally stopped jerking awake at every footstep overhead.\n\n\"I cannot sleep,\" Jana says.\n\n\"Neither can I.\"\n\nThe hiding place has no room for pretending this is clean. It only has enough room for honesty, if both of you keep your voices low.\n\nWhen she comes closer, it is not payment. Not gratitude. Not safety. It is two people borrowing warmth in a place built for running.\n\nLater, under the low beams, you see the mark on her hip.\n\nA circle cut by a line.\n\nJana feels you stop.\n\n\"You know it,\" she says.\n\nThe memory opens with the smell of ash and wet wool. A red shawl on a floor. A hand closing yours around the sign before you can erase it.\n\nWhen you return to yourself, Jana is still beside you.\n\n\"People hide in cellars,\" she says. \"Marks hide under skin. Neither means they are gone.\"';

  @override
  String get sceneSevenBestMilaEndingOutput =>
      'Mila falls asleep with her face in Jana\'s lap.\n\nJana does not sleep.\n\nThe innkeeper put a bowl of soup down on the table without a word, then another in front of you. It\'s the first thing in this inn that no one has charged you for.\n\n\"Mali Radojica won\'t forget,\" she says.\n\n\"Me neither.\"\n\n\"Good. Then you are alike in one useful thing.\"\n\nJana looked at the debt book, the blue ribbon and the breathing child.\n\n\"Now what?\"\n\nThe innkeeper locked the door.\n\n\"Now we are waiting for the people who think they own the road to realize that there is another side to the road.\"';

  @override
  String get sceneSevenMilaSavedBandSurvivesOutput =>
      'Mila is alive.\n\nThat\'s enough for Jana.\n\nNot enough for a room.\n\nMali Radojica is no longer at the bar. Kele\'s laughter faded from the inn. Radan\'s chair remained overturned, as a promise that someone would return to straighten it with someone else\'s head.\n\nThe innkeeper doesn\'t say you did the right thing.\n\nIt says:\n\n\"Lock the door when you sleep.\"\n\nIn a place like this, it\'s almost the same.';

  @override
  String get sceneSevenMilaReturnedCorruptRewardOutput =>
      'Mila is sleeping.\n\nJana doesn\'t.\n\nThe money is still on the table, untouched. It seems small compared to what you asked for instead.\n\n\"People like to think that evil is recognized,\" says Jana quietly. \"Horns. Stench. Black eyes.\"\n\nHe looked at you.\n\n\"It would be easier if that were the case.\"\n\nYou don\'t answer.\n\nThere is no answer that doesn\'t ask you to be better than you were.';

  @override
  String get sceneSevenBandEndingOutput =>
      'The inn remains lit and small behind you.\n\nYou have money in your bag. In the sleeve paklc. Road token in pocket.\n\nBehind a wall, Jana learns what silence sounds like after the last hope.\n\nBehind the other, the innkeeper counts what is left of the place that was once hers.\n\nMali Radojica walks beside you like a man who doesn\'t hurry because he knows the road will wait.\n\n\"The first rule,\" he says. \"Don\'t carry someone else\'s guilt if you can sell it to someone.\"\n\nKele laughed.\n\nYou don\'t.\n\nStill.';

  @override
  String get sceneSixChoiceBackDownSecondBear => 'Stand still and let it pass';

  @override
  String get sceneSixSecondBearBackDownOutput =>
      'You do not reach for a weapon. The bear measures you, then passes close enough for you to feel its breath. The forest takes it back and leaves you alive.';

  @override
  String get sceneSixChoiceUseArmorAsBait => 'Use the armor as bait';

  @override
  String get sceneSevenChoiceTalkToBert => 'Talk to Mali Radojica';

  @override
  String get sceneSevenTalkToBertOutput =>
      'Mali Radojica speaks more quietly than the others. Kele laughs for him, while Radan guards the door. Nobody needs to explain who decides when a man disappears.';

  @override
  String get sceneSevenChoiceAskBandAboutRoad => 'Ask the band about the road';

  @override
  String get sceneSevenAskBandAboutRoadOutput =>
      'Mali Radojica says the Valley road still exists, but omits who charges for it. Kele mentions the charcoal shed, then quickly returns to his cup. Even a half-truth is a clue.';

  @override
  String get sceneSevenChoiceDrinkWithBand => 'Drink with them';

  @override
  String get sceneSevenDrinkWithBandOutput =>
      'Drink loosens Kele\'s tongue and his pockets. He talks about dice, locks, and a child who saw the wrong cart. Mali Radojica remembers how much you drink.';

  @override
  String get sceneSevenChoiceAskBandAboutMila =>
      'Ask the band directly about Mila';

  @override
  String get sceneSevenAskBandAboutMilaDirectOutput =>
      'Kele\'s smile remains too long. Mali Radojica says he knows no child, while Radan is already looking toward the back door. The question gave you an answer and made you a target.';

  @override
  String get sceneSevenChoiceTalkDownBand => 'Talk them down';

  @override
  String get sceneSevenChoiceLetBandSearch => 'Let them search you';

  @override
  String get sceneSevenChoiceHideKnife => 'Hide the knife from them';

  @override
  String get sceneSevenHideKnifeFromBandOutput =>
      'You cover the hilt before Kele approaches. One step, one lie, and the right angle are enough to send his gaze elsewhere. The knife remains yours, and Milisa\'s name still has no body.';

  @override
  String get sceneSevenChoiceKnifeTruth => '\"I found it on a dead man.\"';

  @override
  String get sceneSevenChoiceShowLetter => 'Show the love letter';

  @override
  String get sceneSevenChoiceLieBoughtKnife => 'Lie that you bought the knife';

  @override
  String get sceneSevenChoiceClaimKilledFriend => 'Say you killed him';

  @override
  String get sceneSevenChoiceShowStrangeKey => 'Show the dark key';

  @override
  String get sceneSevenChoiceStealBobbyPin => 'Steal Kele\'s lockpick';

  @override
  String get sceneSevenChoiceGambleBobbyPin => 'Win the lockpick at dice';

  @override
  String get useRoadBobbyPinOutput =>
      'The borrowed lockpick works more cleanly than your own tool. It is not your craft, but the lock cannot tell the difference.';

  @override
  String get sceneSevenChoiceAskJanaLastSeen =>
      'Ask Jana when she last saw Mila';

  @override
  String get sceneSevenChoiceAskJanaTruth => 'Ask what she has not told you';

  @override
  String get sceneSevenChoiceTalkTavernkeeper => 'Talk to the tavernkeeper';

  @override
  String get sceneSevenChoiceAcceptTavernkeeperQuest =>
      'Pull out the debt ledger as proof';

  @override
  String get sceneSevenChoiceInspectRibbon => 'Inspect the blue ribbon';

  @override
  String get sceneSevenChoiceInspectAsh => 'Inspect the pipe ash';

  @override
  String get sceneSevenChoiceInspectTracks => 'Inspect the cart tracks';

  @override
  String get sceneSevenChoiceSearchStable => 'Search the stable';

  @override
  String get sceneSevenChoiceUnlockShedBobbyPin =>
      'Pick the charcoal-shed lock';

  @override
  String get sceneSevenChoiceUnlockShedKey =>
      'Open the shed with the tavernkeeper\'s key';

  @override
  String get sceneSevenChoiceForceShed => 'Force the charcoal-shed door';

  @override
  String get sceneSevenChoiceTellMilaMotherKnows =>
      '\"She knows. She is looking for you.\"';

  @override
  String get sceneSevenTellMilaMotherKnowsOutput =>
      '\"She knows. She is looking for you.\" Only then does Mila allow herself one short sob. She trusts you enough to stand.';

  @override
  String get sceneSevenChoiceWarnMila => '\"Stay quiet if you want to live.\"';

  @override
  String get sceneSevenWarnMilaOutput =>
      'Mila nods without question. She will obey, but now she fears you almost as much as the people behind the door.';

  @override
  String get sceneSevenChoiceAskMilaSaw => 'Ask Mila what she saw';

  @override
  String get sceneSevenChoiceRescueFight => 'Fight your way out with Mila';

  @override
  String get sceneSevenChoiceRescueStealth => 'Get Mila out unseen';

  @override
  String get sceneSevenChoiceRescueDeception =>
      'Deceive the band about the buyer';

  @override
  String get sceneSevenChoicePayBandForMila => 'Pay the band for Mila';

  @override
  String get sceneSevenChoiceSellMilaToBand => 'Sell Mila to Mali Radojica';

  @override
  String get sceneSevenChoiceDoubleAgentRescueMila =>
      'Betray the band and get Mila out';

  @override
  String get sceneSevenChoiceBandCommit => 'Commit to the band';

  @override
  String get sceneSevenChoiceBandDoubleAgent => 'Take the job to betray them';

  @override
  String get sceneSevenChoiceRobEveryone => 'Betray Jana and the band';

  @override
  String get sceneSevenChoiceHandMilaBuyer => 'Hand Mila to the buyer';

  @override
  String get sceneSevenChoiceConsensualIntimacy =>
      'Stay when Jana comes to you';

  @override
  String get sceneSevenJanaExtendedIntroOutput =>
      'Jana does not look like a woman waiting for rescue. She looks like a woman who has counted every person in the room and decided none belongs to her. The red shawl lies low across her shoulder, arranged like a curtain over a window. If you came to ask my price, ask when my child is alive, she says softly. In this tavern, some sentences are heard even when whispered.';

  @override
  String get sceneSevenBandArrivesAtCoalShedOutput =>
      'The conversation ends when wet gravel grinds outside the charcoal shed. One pair of footsteps stops at the door. Another moves beneath the window. A third remains farther back, where a man can watch both exits. Kele\'s voice comes through the wood: \"Long talk for someone who only came for coal.\" Mali Radojica tells him to be quiet. The handle begins to turn. They have come for Mila.';

  @override
  String get sceneEightTitle => 'Scene 8 - Song at the old ford';

  @override
  String get sceneEightBody =>
      'The road from the tavern descends toward the Valley before the Valley shows you a single house.\n\nFirst comes the water, grinding stone beyond the willows. Mud grips your boots. The air smells of shells, wet wood, and something sweet that does not belong to the river.\n\nThen you hear a song. Around the bend lies an overturned merchant cart, its wares scattered but not taken. A thin man in a once-expensive green coat sits on the axle, blood on his lip and a small tambourine with a broken string in his hand.\n\n\"Nešo,\" he says. \"But Nešo is for mothers, debts, and people trying to arrest me. You call me Shonelica. And now that we are friends, help me get my sister back before I start looking desperate.\"';

  @override
  String get sceneEightChoiceObserveShonelica =>
      'Observe the man and cart before approaching';

  @override
  String get sceneEightObserveShonelicaOutput =>
      'You hold back. His voice keeps the tune, but his foot does not, and his eyes return to the willows. Two purses of copper still lie beneath the cart. Common thieves would not leave them. They took someone and one small bag, then scattered the rest to make the attack look simple.';

  @override
  String get sceneEightChoiceAskWhatHappened => '\"What happened?\"';

  @override
  String get sceneEightAskWhatHappenedOutput =>
      '\"Four of them,\" Nešo says. Two held him while the fourth took Dunja, his sister. She shoved him under the cart before they bound her and carried her toward the water. His smile remains, but his voice stops acting. \"They did not take the silver.\"';

  @override
  String get sceneEightChoiceAskNickname =>
      '\"Why do you call yourself Shonelica?\"';

  @override
  String get sceneEightAskNicknameOutput =>
      '\"Because Nešo sounds like a man who owes you two coins and an apology. Shonelica sounds like a man you will forgive for both.\" He studies you. \"And you look like a man who could use a name he chose himself.\" The words strike somewhere that is not a wound. He is wise enough not to ask.';

  @override
  String get sceneEightChoiceRobShonelica => 'Rob him and keep walking';

  @override
  String get sceneEightRobShonelicaOutput =>
      'You take his copper, a silver clasp, and the last intact perfume bottle. When you reach for the tambourine, he holds it to his chest. \"It is worth nothing.\" — \"Then you will not miss it.\" He does not sing as you leave. Behind you remain a man without a sister and a song without a voice.';

  @override
  String get sceneEightChoiceRefuseQuest => '\"I do not have time.\"';

  @override
  String get sceneEightRefuseQuestOutput =>
      'Nešo nods as if you told him the hour. \"Nobody has time until somebody of theirs disappears.\" The song returns behind you as you walk away. It is worse now, not because his voice is weaker, but because he knows nobody is listening.';

  @override
  String get sceneEightChoiceAcceptForPayment => '\"I will help if you pay.\"';

  @override
  String get sceneEightAcceptForPaymentOutput =>
      'Nešo does not pretend to be offended. He offers six silver coins, two clasps he can sell as silver to people who do not bite metal, and an innkeeper\'s debt in Lower Valley. \"Bring Dunja back alive and choose which part of my future pays you.\"';

  @override
  String get sceneEightChoiceAcceptWithoutPayment =>
      '\"I will help. Keep your money.\"';

  @override
  String get sceneEightAcceptWithoutPaymentOutput =>
      'For the first time Nešo looks at you without a smile. \"Do not give a man like me a reason to trust you. We become tiresome.\" He takes the tambourine and stands through the pain. \"Fine. Then I pay by coming with you.\"';

  @override
  String get sceneEightChoiceAskKidnappers => 'Ask about the kidnappers';

  @override
  String get sceneEightAskAboutKidnappersOutput =>
      'One was broad, one coughed, and one smelled of burned honey. The fourth had a scar over his left brow and gray hair on only one side. They called him Vidan. The name opens no memory, yet your body answers before your mind: recognition without an image.';

  @override
  String get sceneEightChoiceAskDunjaBag => 'Ask what Dunja carried';

  @override
  String get sceneEightAskAboutDunjaBagOutput =>
      'They took only Dunja\'s yellow bag: thread, needles, dyes, a mirror shard, and blue salt used for cloth and mildew. Silver and perfume remained. They took a woman and something most people would not know how to sell. The attack has a shape now, but not yet a reason.';

  @override
  String get sceneEightChoiceSearchCart => 'Search the cart and ground';

  @override
  String get sceneEightSearchCartOutput =>
      'You find pale mud made from crushed river shells, wet reed seed, and a torn sleeve stained with black resin that smells of sweet smoke. \"Not tobacco,\" Nešo says. \"I know what people look like after breathing too much of it.\"';

  @override
  String get sceneEightChoiceFollowTrail =>
      'Follow the tracks through the willows';

  @override
  String get sceneEightFollowPartialTrailOutput =>
      'The tracks vanish where ash was scattered over wet earth, but thin resin marks remain on branches. Beyond the last willow stands a leaning hut. Behind it, hidden by woven fencing, grows a garden too green and too carefully concealed.';

  @override
  String get sceneEightChoiceApproachTomaHut => 'Approach the leaning hut';

  @override
  String get sceneEightApproachTomaHutOutput =>
      'An old man meets you before the door, hoe in one hand and a clay pipe in the other. Its smoke smells like the torn sleeve. \"You lost the road.\" Nešo eyes the ordered rows. \"And you found summer.\" The old man watches only you. His hoe shifts like a warning.';

  @override
  String get sceneEightChoiceAskTomaGarden => 'Ask Toma about the garden';

  @override
  String get sceneEightAskTomaGardenOutput =>
      'Toma calls it medicine, but the far rows are rotting. \"I need blue salt to stop the fungus.\" Nešo\'s smile dies. \"Dunja carried blue salt.\" The old man\'s hand tightens, not because he knows Dunja, but because he knows who would seek what she carried.';

  @override
  String get sceneEightChoiceInspectGarden => 'Inspect the plants';

  @override
  String get sceneEightInspectTomaGardenOutput =>
      'Mint, wormwood, and yarrow line the outside, enough to satisfy a glance from the road. Behind them, waxy stalks have been cut near the root to bleed dark resin. Toma does not harvest these plants as medicine. He milks them. One resin cake is wrapped in the same greasy cloth found at the cart.';

  @override
  String get sceneEightChoiceSearchTomaHut => 'Search the hut';

  @override
  String get sceneEightSearchTomaHutOutput =>
      'Beneath a floorboard you find scales, lead weights, waxed packets, and a map of two split willows by the water. Its back reads: \"four cakes—old ford; two bags—scarred man; blue salt—double measure.\" Toma fills the doorway. \"You do not know what you see.\" — \"I know enough.\"';

  @override
  String get sceneEightChoiceConfrontTomaTrade =>
      '\"Who buys your Dreamer resin?\"';

  @override
  String get sceneEightConfrontTomaTradeOutput =>
      'Toma admits making resin for the river men. He told them traveling dyers carry blue salt and promised double measure for a full bag. \"I never told them to take a woman.\" Nešo steps close. \"You only described which bag to look for.\" Toma has no answer that absolves him.';

  @override
  String get sceneEightChoiceThreatenTomaGarden => 'Threaten to burn the crop';

  @override
  String get sceneEightThreatenTomaGardenOutput =>
      'You hold an unlit lamp over the dry cloth. \"One spark and half the Valley sees what you hid.\" His hoe falls. \"Old ferry camp, north bank, two willows split by lightning. Vidan leads them.\" Toma lowers his gaze when you say Dunja is not goods. \"To him, she is.\"';

  @override
  String get sceneEightChoiceBargainToma =>
      'Promise blue salt if Dunja survives';

  @override
  String get sceneEightBargainWithTomaOutput =>
      '\"If we bring her back alive, you may speak with her. If not, you get no grain.\" Toma calculates the worth of his crop and points to the old ford, warning of a bell tied to the reeds. Outside Nešo says, \"You did not promise him the salt.\" — \"I promised a conversation.\"';

  @override
  String get sceneEightChoiceMakeTomaUnderstand =>
      '\"They did not take a bag. They took a woman.\"';

  @override
  String get sceneEightMakeTomaUnderstandOutput =>
      '\"I did not know,\" Toma says. \"Now you do. That changes what you do next.\" At last he gives you the location and a grafting knife, explaining that the cage has a soft hinge pin. Nešo does not thank him; he has not earned that. But he takes the knife.';

  @override
  String get sceneEightChoiceFindCamp => 'Find the old ford';

  @override
  String get sceneEightFindRiverCampOutput =>
      'Two lightning-split willows hide an old ferry camp: four men, two reed huts, a dead boat, and a cage built from merchant-cart parts. Dunja sits bound but upright. Vidan stands by the fire. Something inside you moves before you fully see his face. Your body remembers him.';

  @override
  String get sceneEightChoiceObserveCamp => 'Observe the camp';

  @override
  String get sceneEightObserveBanditCampOutput =>
      'From the reeds you learn the four men\'s positions, the boat, and the old winch rope that could fall between fire and cage. The lock is small and the hinge pin soft. Dunja has already drawn a needle from her hem and works at the rope. She is not waiting for rescue. She is making time.';

  @override
  String get sceneEightChoiceRecognizeVidan => 'Study the familiar bandit';

  @override
  String get sceneEightRecognizeVidanOutput =>
      'Vidan touches his knife three times and the world folds: rain, wet rope, crates sealed with church wax. Your old voice orders that the last must not cross. Your hand cuts the ferry line; three crates and gleaming bottles vanish into the flood. Someone shouts your name, but the memory swallows it. You return to the reeds with a knife in hand.';

  @override
  String get sceneEightChoiceAskVidanMemory => '\"Where do I know you from?\"';

  @override
  String get sceneEightAskVidanMemoryOutput =>
      'Vidan recognizes you. \"Gray Ford. Seven nights before the church. I held the ferry for your people—clean boots, church wax, crates. Then you cut the line, burned the ledger, and sent half their blessing downriver.\" He thought you dead. Now he knows many people will pay to learn they were wrong.';

  @override
  String get sceneEightChoiceShowKeyVidan => 'Show Vidan the dark key';

  @override
  String get sceneEightShowKeyToVidanOutput =>
      'Vidan\'s smile dies when he sees the key. \"Put it away.\" He does not know what it opens, but he knows the mark. \"People carrying that sign do not open doors. They decide who stays behind them.\" Dunja notices that the leader is uncertain for the first time.';

  @override
  String get sceneEightChoicePreparedFight => 'Attack with a plan';

  @override
  String get sceneEightPreparedFightSuccessOutput =>
      'You do not attack four men. You attack their arrangement. The winch crashes through camp; Dunja drives her needle into the guard\'s hand, and Nešo\'s ruined tambourine steals their eyes. Your body reads Vidan\'s feint before it begins. When the fight ends, two men are dead, a third cannot run, and Vidan kneels disarmed. Dunja opens her own cage. \"You are late,\" she tells Nešo, then embraces him.';

  @override
  String get sceneEightChoiceRecklessFight => 'Attack without preparation';

  @override
  String get sceneEightRecklessFightDeathOutput =>
      'You move before you understand their positions. That is the whole mistake. Your body can remember battle; it cannot invent blood, armor, or an angle you never studied. You fall into shallow water as Nešo cries Dunja\'s name. Vidan says, \"He should have stayed dead.\" The river carries away the rest.';

  @override
  String get sceneEightChoiceShonelicaDistract =>
      'Have Shonelica distract them with a song';

  @override
  String get sceneEightShonelicaDistractionOutput =>
      'Nešo walks onto the path singing something obscenely cheerful. \"I seek four bandits, one sister, and an audience with very low standards!\" Two men move toward him, Vidan turns, and the guard laughs. Dunja does not. She hears her brother sing the verses in the wrong order and reaches for the hinge. She is ready.';

  @override
  String get sceneEightChoiceUnlockCage => 'Pick the cage lock';

  @override
  String get sceneEightUnlockCageOutput =>
      'The pick enters the lock while Nešo sings. Dunja catches the door before it squeals, slips through the reeds, and retrieves her bag. Vidan turns as her scarf vanishes behind a willow. He recognizes you. You raise a finger to your lips like an old command. One breath passes without alarm. It is enough.';

  @override
  String get sceneEightChoiceCutCagePin => 'Cut the cage pin with a knife';

  @override
  String get sceneEightCutCagePinOutput =>
      'Your knife works beneath the soft pin while Dunja presses from the far side with her needle. \"On three.\" The pin breaks before two. She squeezes through as Nešo misses a note so horribly that the bandits\' laughter covers the metal falling into mud.';

  @override
  String get sceneEightChoiceNegotiateBlueSalt => 'Bargain with the blue salt';

  @override
  String get sceneEightNegotiateBlueSaltOutput =>
      'You claim Toma cannot use the salt without Dunja. \"Blue salt kills roots if used wrong,\" she lies without hesitation. Vidan releases her because a living person is more useful than a dead one, not because he remembered she was human. The bandits and Toma\'s trade survive with her.';

  @override
  String get sceneEightChoiceRansomDunja => 'Ransom Dunja';

  @override
  String get sceneEightRansomDunjaOutput =>
      'You lay coin and valuable equipment in the mud. Vidan counts everything twice and unlocks the cage. \"If she talks about us—\" — \"Then you sold her to the wrong man.\" For a moment he sees an old memory in your face, then releases Dunja.';

  @override
  String get sceneEightChoiceTakeBanditCut => 'Take Vidan\'s money and leave';

  @override
  String get sceneEightTakeBanditCutOutput =>
      'Vidan throws you a heavy purse. Toma gets salt, they get resin, and you get a reason not to remember this bank. Dunja watches without begging. You take the money while Nešo\'s song beyond the willows still believes it is distracting them for you. He does not know it needed to distract you from the man inside you.';

  @override
  String get sceneEightChoiceSpareVidan => 'Spare Vidan';

  @override
  String get sceneEightSpareVidanOutput =>
      'Vidan says he will tell the network you live, but gives you the clean-booted man\'s name: Orven, now in Lower Valley. You take his knife and release him. \"You still make the same mistake,\" he says. \"You leave witnesses.\" He vanishes before you decide whether it was threat or advice.';

  @override
  String get sceneEightChoiceKillVidan => 'Kill Vidan';

  @override
  String get sceneEightKillVidanOutput =>
      'Vidan knows before you show the choice. \"I knew they did not take everything from you.\" He does not beg. You finish quickly. As you wipe the knife, you see a younger Vidan holding the ferry line. Then you left him alive. Now you do not. You cannot tell which version of you was the mistake.';

  @override
  String get sceneEightChoiceAskDunjaBlueSalt =>
      'Ask Dunja about the blue salt';

  @override
  String get sceneEightDunjaBlueSaltRevealOutput =>
      'Dunja empties the taken bag, then opens her skirt hem and draws out a second packet. She lied that more salt existed so the bandits would need her alive. \"Who told them what I carried?\" she asks. You and Nešo exchange a look. The truth is heavier than the packet in her hand.';

  @override
  String get sceneEightChoiceReturnBlueSalt => 'Return the blue salt to Dunja';

  @override
  String get sceneEightReturnBlueSaltOutput =>
      'You give the packet to Dunja. Toma may lose his crop and the bandits may find another grower. \"Lovely when a good deed fixes everything,\" Nešo says. Dunja elbows him. \"It did not fix everything, but it fixed me.\" Less than victory. Enough.';

  @override
  String get sceneEightChoiceGiveSaltToma => 'Give the blue salt to Toma';

  @override
  String get sceneEightGiveBlueSaltToTomaOutput =>
      'Toma takes the packet like a man given his breath back. Nešo no longer smiles. \"It was not her bargain.\" Toma brings silver, resin, and a river-trader token. \"For the road.\" — \"For somebody else\'s weakness,\" Dunja answers. The garden already looks greener because you know what it will become.';

  @override
  String get sceneEightChoiceDestroyOperation =>
      'Destroy the salt and Toma\'s garden';

  @override
  String get sceneEightDestroyTomaOperationOutput =>
      'You pour the salt into the river and burn only the hidden rows, not the hut holding Toma\'s years and food. Waxy leaves burn with sweet black smoke. \"I could have stopped,\" Toma says. \"You did not.\" Perhaps you ended one trade, not the network, but this crop will poison no more nights.';

  @override
  String get sceneEightChoiceTakeReward => 'Take the promised reward';

  @override
  String get sceneEightTakeShonelicaRewardOutput =>
      'Nešo places six silver coins on the chest. No bargaining, no false clasp. \"I said six.\" Dunja reties the tambourine string; her hands shake, but the knot holds. You take the money. \"Do not get used to it,\" Nešo says. \"Shonelica has a reputation.\"';

  @override
  String get sceneEightChoiceRefuseLateReward => 'Refuse the reward after all';

  @override
  String get sceneEightRefuseLateRewardOutput =>
      'The silver stays on the chest. Dunja tries to name it payment for blood and equipment, but you refuse. At last she returns it to the purse. \"Fine. Then we owe you a favor,\" she says. \"That is usually more expensive.\"';

  @override
  String get sceneEightChoiceAcceptShonelicaContact =>
      'Accept Nešo\'s song and contact';

  @override
  String get sceneEightShonelicaAllyOutput =>
      'Nešo gives you a wooden token carved with a tambourine. At the market under three bells, show it to the woman who sells empty bottles. Dunja repairs the string while Nešo sings of a nameless man who cut the river before the river cut him. You dislike how good it sounds—and how your body knows the melody.';

  @override
  String get sceneEightChoiceLeaveForValley => 'Continue into the Valley';

  @override
  String get sceneEightLeaveForValleyOutput =>
      'The river remains behind you, but not its sound. Gray Ford. Seven nights before the church. You cut the rope, and someone tried to erase you for it. Roofs, chimneys, and three roads emerge through the mist. Orven is somewhere ahead; perhaps others already know a dead man walks. You enter without a name, but no longer without a trail.';
}
