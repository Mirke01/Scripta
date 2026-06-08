// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get helloWorld => '¡Hola Mundo!';

  @override
  String get login => 'Iniciar sesión';

  @override
  String get signInToContinue => 'Inicia sesión para continuar';

  @override
  String get email => 'Correo electrónico';

  @override
  String get enterEmailHint => 'Introduce tu correo electrónico aquí';

  @override
  String get password => 'Contraseña';

  @override
  String get enterPasswordHint => 'Introduce tu contraseña aquí';

  @override
  String get notRegisteredYet => '¿No estás registrado? Regístrate aquí';

  @override
  String get errorUserNotFound => 'Usuario no encontrado';

  @override
  String get errorWrongCredentials => '¡Credenciales incorrectas!';

  @override
  String get errorAuthError => 'Error de autenticación';

  @override
  String get register => 'Registrarse';

  @override
  String get createAccountToGetStarted => 'Crea una cuenta para comenzar';

  @override
  String get alreadyRegistered => '¿Ya estás registrado? Inicia sesión aquí';

  @override
  String get errorWeakPassword => 'Contraseña débil';

  @override
  String get errorEmailAlreadyInUse => 'El correo electrónico ya está en uso';

  @override
  String get errorInvalidEmail => 'Este correo electrónico no es válido';

  @override
  String get errorFailedToRegister => 'Error al registrarse';

  @override
  String get verifyEmailTitle => 'Verificar correo';

  @override
  String get verifyYourEmail => 'Verifica tu correo electrónico';

  @override
  String get verificationEmailSent =>
      'Te hemos enviado un correo de verificación. Por favor, revisa tu bandeja de entrada.';

  @override
  String get checkSpamFolderInstruction =>
      'Si no lo ves, revisa tu carpeta de correo no deseado (spam) y la pestaña de Promociones.';

  @override
  String get resendVerification => 'Reenviar verificación';

  @override
  String get restart => 'Reiniciar';

  @override
  String get mainMenuTitle => 'Menú principal';

  @override
  String get signOutTitle => 'Cerrar sesión';

  @override
  String get logoutConfirmation =>
      '¿Estás seguro de que quieres cerrar sesión?';

  @override
  String get cancel => 'Cancelar';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get newGame => 'Nueva partida';

  @override
  String get loadGame => 'Cargar partida';

  @override
  String get selectCampaignLocked => 'Seleccionar campaña (Bloqueado)';

  @override
  String get chapterSelectLocked => 'Seleccionar capítulo (Bloqueado)';

  @override
  String get settings => 'Ajustes';

  @override
  String get createNewGameTitle => 'Nueva partida - Elige un espacio (hasta 5)';

  @override
  String get loadGameTitle => 'Cargar partida - Elige un espacio (hasta 10)';

  @override
  String get newSlot => 'Espacio nuevo';

  @override
  String get saveSlot => 'Espacio guardado';

  @override
  String get start => 'Comenzar';

  @override
  String get load => 'Cargar';

  @override
  String get language => 'Idioma';

  @override
  String get todoSlotPreview =>
      'TODO: mostrar vista previa / metadatos del espacio';

  @override
  String get todoSaveTimestamp => 'TODO: mostrar fecha de guardado / progreso';

  @override
  String get todoLanguageSelection =>
      'TODO: añadir selección de idioma (ej. inglés / serbio)';
}
