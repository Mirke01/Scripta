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
  String get continueWithGoogle => 'Continuar con Google';

  @override
  String get quickGoogleSignIn => 'Acceso rápido con Google';

  @override
  String get orViaEmail => '— o por correo electrónico —';

  @override
  String get authEpigraph =>
      '«Cada decisión deja huella en la piedra o en la sangre.»';

  @override
  String get sessionKeptHint => 'La sesión permanece activa';

  @override
  String get passwordStrengthLabel => 'Fuerza del sello';

  @override
  String get passwordStrengthWeak => 'Chispa';

  @override
  String get passwordStrengthMedium => 'Llama';

  @override
  String get passwordStrengthStrong => 'Hoguera';

  @override
  String get orContinueWith => 'o';

  @override
  String get confirmPassword => 'Confirmar contraseña';

  @override
  String get confirmPasswordHint => 'Repite tu contraseña';

  @override
  String get forgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get resetPasswordTitle => 'Restablecer contraseña';

  @override
  String get resetPasswordDescription =>
      'Introduce tu correo electrónico y te enviaremos un enlace para restablecer tu contraseña.';

  @override
  String get sendResetLink => 'Enviar enlace';

  @override
  String get passwordResetSent =>
      'Se ha enviado un enlace para restablecer la contraseña a tu correo.';

  @override
  String get errorEmptyEmail => 'Por favor, introduce tu correo electrónico.';

  @override
  String get errorEmptyPassword => 'Por favor, introduce tu contraseña.';

  @override
  String get errorPasswordsDoNotMatch => 'Las contraseñas no coinciden.';

  @override
  String get errorTooManyRequests =>
      'Demasiados intentos fallidos. Inténtalo de nuevo en unos minutos.';

  @override
  String get errorNetworkFailed =>
      'Error de red. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get errorAccountExistsDifferentCredential =>
      'Ya existe una cuenta con este correo mediante otro método de acceso.';

  @override
  String get errorDialogTitle => 'Aviso';

  @override
  String get okButton => 'Aceptar';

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
  String get chapterSelect => 'Seleccionar capítulo';

  @override
  String get settings => 'Ajustes';

  @override
  String get createNewGameTitle => 'Nueva partida - Elige un espacio (hasta 5)';

  @override
  String get loadGameTitle => 'Cargar partida - Elige un espacio (hasta 5)';

  @override
  String get newSlot => 'Espacio nuevo';

  @override
  String get saveSlot => 'Espacio guardado';

  @override
  String get start => 'Comenzar';

  @override
  String get load => 'Cargar';

  @override
  String get emptySlot => 'Espacio vacío';

  @override
  String get allocatedSlot => 'Asignado';

  @override
  String get deleteSlot => 'Eliminar';

  @override
  String get deleteSlotConfirmationTitle => '¿Eliminar espacio de partida?';

  @override
  String get deleteSlotConfirmationMessage =>
      '¿Seguro que quieres eliminar este espacio? Se borrarán su autoguardado y todas las partidas guardadas manualmente.';

  @override
  String get deleteSaveConfirmationTitle => '¿Eliminar partida guardada?';

  @override
  String get deleteSaveConfirmationMessage =>
      '¿Seguro que quieres eliminar esta partida guardada? Solo se borrará este espacio de guardado manual.';

  @override
  String get startOrLoadGameSlotFirst =>
      'Inicia o carga un espacio de partida primero.';

  @override
  String get saveGameButton => 'Guardar partida';

  @override
  String get saveGameSuccessMessage => 'Partida guardada.';

  @override
  String get previousChoicesButton => 'Ver elecciones anteriores';

  @override
  String get previousChoicesTitle => 'Elecciones anteriores';

  @override
  String get language => 'Idioma';

  @override
  String get changeLanguageOption => 'Cambiar idioma';

  @override
  String get quitGameOption => 'Dejar';

  @override
  String get gameOverTitle => 'Fin de la partida';

  @override
  String get gameOverClosingText1 =>
      'La oscuridad se lleva el resto. Tu historia termina aquí, a menos que elijas dónde volver a empezar.';

  @override
  String get gameOverClosingText2 =>
      'El camino no te guarda luto. Al amanecer, la lluvia ha diluido tu sangre en el polvo y el mundo ya ha encontrado otro silencio que guardar.';

  @override
  String get gameOverClosingText3 =>
      'Ninguna canción lleva tu nombre más allá de este lugar. Quienes podrían haberte recordado solo recordarán que alguien nunca llegó.';

  @override
  String get gameOverClosingText4 =>
      'En algún lugar más allá de la oscuridad, la voz silenciosa continúa sin ti. Quizá haya perdido una mano, pero no su propósito.';

  @override
  String get reloadLastSave => 'Cargar la última partida';

  @override
  String get startOver => 'Empezar de nuevo';

  @override
  String get gameOverNoSaveAvailable =>
      'No hay ninguna partida guardada disponible.';

  @override
  String get introSceneTitle => 'Prólogo';

  @override
  String get introSceneBody =>
      'Hay lugares que tardan mucho en admitir que algo ha cambiado.\nLlega la mañana. El humo se alza. La campana llama.\nY el mundo, por un instante, parece como si mereciera confianza.\nEntonces aparecen los detalles pequeños.\nUna tos que dura más de lo que debería.\nPuertas que se cierran un poco antes.\nUna madre que no deja salir a su hijo, pero no dice por qué.\nUn hombre que se persigna dos veces en lugar de una.\nNadie dice la verdad.\nNo porque no la conozcan.\nSino porque, dicha en voz alta, se volvería real.\nAsí que esperan.\nEsperan a que pase.\nEsperan a que otro lo admita primero.\nPero algunas mañanas no arreglan nada.\nSolo traen más silencio.\n\nEn algún lugar bajo la iglesia, un hombre abre los ojos.\nNo sabe dónde está.\nNo sabe su nombre.\nNo sabe quién lo dejó allí, ni por qué alguien lo encerró abajo.\nSolo siente el frío bajo la mejilla.\nEl olor de algo que estuvo demasiado tiempo encerrado.\nY sangre bajo las uñas que quizá no sea suya.\nAlguien cerró la puerta con llave.\nAlguien tenía una razón.';

  @override
  String get introSceneContinue => 'Continuar';

  @override
  String get sceneOneTitle => 'Escena 1 - Despertar en la sala inferior';

  @override
  String get sceneOneBody =>
      'Despiertas sobre la piedra.\nAl principio piensas que tienes el rostro en el agua. Pero no es agua. La piedra solo está fría y húmeda - por la humedad, el aliento, algo que no quieres descubrir.\nIntentas moverte. El cuerpo apenas te obedece.\nNo acude ningún nombre.\nNingún lugar responde cuando buscas en la memoria.\nSolo queda una pregunta: ¿cómo llegaste aquí?';

  @override
  String get sceneOneChoiceLookAtSelf => 'Mírate';

  @override
  String get sceneOneChoiceSearchRoom => 'Registrar la habitación';

  @override
  String get sceneOneChoiceInspectWallCorpse =>
      'Examinar el cadáver junto a la pared';

  @override
  String get sceneOneChoiceInspectDoorCorpse =>
      'Examinar el cadáver junto a la puerta';

  @override
  String get sceneOneChoiceForceDoor => 'Intentar forzar la puerta';

  @override
  String get sceneOneChoicePickLock => 'Intentar forzar la cerradura';

  @override
  String get sceneOneChoiceUnlockDoor => 'Intentar abrir con la llave';

  @override
  String get sceneOneChoiceExitRoom => 'Salir afuera';

  @override
  String get sceneOneChoiceCallForHelp => 'Pedir ayuda';

  @override
  String get sceneOneChoiceInspectThirdCorpse =>
      'Examinar el cadáver bajo la mesa';

  @override
  String get sceneOneLookAtSelfOutput =>
      'Bajas la mirada.\nLlevas una camisa campesina áspera. Las mangas son demasiado cortas. La tela te raspa el cuello – como si no fuera tuya. En la muñeca izquierda ves una marca más clara alrededor de la piel. Fina, regular. Como si algo hubiera estado allí durante mucho tiempo y ahora faltara. Tienes sangre bajo las uñas. No sabes si es tuya.\nEntonces sientes un dolor sordo y latente en el costado. Cuando levantas el borde de esa camisa ajena, encuentras un corte. No es profundo, las entrañas están a salvo, pero sangra lenta y obstinadamente. Intentas hacer un movimiento rápido hacia un lado, solo para comprobar tus reflejos, pero un dolor agudo te atraviesa de inmediato y te obliga a encorvarte.';

  @override
  String get sceneOneSearchRoomFirstOutput =>
      'La vista se te aclara poco a poco.\nNo lo suficiente para que el mundo vuelva a ser normal. Solo lo suficiente para que deje de deshacerse. Las paredes recuperan sus bordes. El suelo vuelve a ser suelo. La puerta vuelve a ser puerta.\nCon la claridad llega algo peor.\nJunto al muro frío yace un cuerpo. Inmóvil. Torcido en un ángulo extraño, como si alguien lo hubiera arrojado allí. Otro está sentado junto a la puerta, con la cabeza caída sobre el pecho.\nDos cuerpos. Dos muertos.\nNo te resultan familiares. Tu propio nombre sigue ausente. Y lo peor de todo - no entiendes por qué tú sigues respirando.';

  @override
  String get sceneOneSearchRoomRepeatOutput =>
      'Intentas mirar con más atención.\nSuena más fácil de lo que es. Cada vez que mueves la mirada, la habitación la sigue por un instante.\nNo ves nada nuevo. O todavía no sabes mirar como deberías.';

  @override
  String get sceneOneSearchRoomPotionOutput =>
      'Ahora ves mejor.\nY por eso notas algo que antes pasaste por alto. Bajo la mesa, apenas visible en esta sombra, tendido -\nUn tercer cuerpo.';

  @override
  String get sceneOneForceDoorFirstOutput =>
      'Te acercas a la puerta. La madera es gruesa, húmeda, reforzada con bandas de hierro.\nTiras una vez. No se mueve. Tiras con más fuerza. Algo se nubla en tu estómago y tienes que apoyar todo el cuerpo hasta que pase.\nEstá cerrada. Desde el otro lado.';

  @override
  String get sceneOneForceDoorSecondOutput =>
      'Golpeas con el hombro. El dolor se derrama por el brazo, sordo y profundo. Puntos blancos aparecen ante tus ojos. Tienes que agarrarte a la banda de hierro para no caer.\nLa puerta no es solo más fuerte que tú. Ahora mismo es más fuerte que el cuerpo que tienes.\n\nAlguien no quería que salieras.';

  @override
  String get sceneOneForceDoorRepeatOutput =>
      'Sabes que no puedes. Lo intentas porque no tienes una idea mejor. Tu hombro te agradecería que pararas.';

  @override
  String get sceneOneForceDoorExhaustedOutput =>
      'Vuelves a colocar el hombro contra la puerta, pero el cuerpo se niega antes de que empiece el golpe.\nYa no te quedan fuerzas para esto. No así. No hasta que algo cambie.';

  @override
  String get sceneOneForceDoorSuccessOutput =>
      'Apoyas el hombro contra la puerta.\nEsta vez el mundo no huye de ti. Las piernas siguen débiles, pero obedecen. Las manos tiemblan, pero no se rinden.\nGolpeas una vez. La madera gime. La segunda vez apuntas más abajo, donde la humedad se ha comido el borde. No sabes por qué ahí. Solo ves que es más débil. El tercer golpe rompe algo en el marco. No la cerradura. La madera que la rodea.\nEl aire frío entra por la grieta.\nLa puerta se abre lo suficiente para que puedas pasar.';

  @override
  String get sceneOnePickLockOutput =>
      'Empujas el alambre dentro de la cerradura.\nEl primer movimiento no hace nada. El segundo se atasca. El tercero casi rompe el alambre.\nEntonces dejas de intentarlo por la fuerza. Solo escuchas. Metal contra metal. En algún lugar dentro, un pequeño diente se niega a moverse.\nTus dedos se calman. La respiración se vuelve lenta.\nEso te asusta. Un hombre que despertó entre los muertos no debería abrir una cerradura con tanta calma.\nPresionas una vez más.\nClic.\nLa cerradura cede. En ese mismo instante, la tosca ganzúa se rompe dentro. Solo logras sacar una mitad inútil, pero la puerta está abierta.';

  @override
  String get sceneOneUnlockDoorOutput =>
      'La llave está fría y es más pequeña de lo que esperabas.\nNo parece una llave para una puerta pesada. Parece más bien la llave de algo que no quiere ser notado.\nLa metes en la cerradura. Entra sin resistencia. La giras una vez - luego un poco más, más hondo de lo que una cerradura común debería permitir.\nDetrás de la madera se mueve algo pesado. No solo el pestillo. Alguna barrera interior.\nLa puerta se abre.';

  @override
  String get sceneOneCallForHelpFirstOutput =>
      'Intentas gritar.\nDe tu garganta solo sale un sonido áspero, seco e irreconocible. Como si no fuera tuyo.\nEl segundo intento es más fuerte. \"¡Heeey!\"\nNadie responde.';

  @override
  String get sceneOneCallForHelpRepeatOutput =>
      'Te detienes. Crees haber oído algo. Afuera. O quizá no. En un silencio así, es difícil distinguirlo.';

  @override
  String get sceneOneWallCorpsePlaceholder =>
      'Te arrodillas junto al cuerpo de la pared.\nEsto conduce a la escena 2.';

  @override
  String get sceneOneDoorCorpsePlaceholder =>
      'Te acercas al cuerpo junto a la puerta.\nEsto conduce a la escena 3.';

  @override
  String get sceneOneThirdCorpsePlaceholder =>
      'Te agachas junto al cuerpo bajo la mesa.\nEsto conduce a la escena 4.';

  @override
  String get sceneOneExitPlaceholder =>
      'Te deslizas por la abertura.\nEsto conduce a la escena 5.';

  @override
  String get sceneTwoTitle => 'Escena 2 - El cadáver junto a la pared';

  @override
  String get sceneTwoBody =>
      'El hombre junto a la pared murió joven.\nO la enfermedad fue lo bastante misericordiosa como para dejarle el rostro.\nYace de lado, una mano bajo el abrigo y la otra sobre el estómago. Como si protegiera algo que ni la muerte logró arrebatarle. Tiene espuma seca en los labios. No lleva anillo en el dedo. Pero la piel en un punto dice que alguna vez lo hubo.';

  @override
  String get sceneTwoChoiceSearchCoat => 'Registrar el abrigo';

  @override
  String get sceneTwoChoiceReadLetter => 'Leer la carta';

  @override
  String get sceneTwoChoiceSearchBoots => 'Registrar las botas';

  @override
  String get sceneTwoChoiceTakeKnife => 'Tomar el cuchillo';

  @override
  String get sceneTwoChoiceSearchCorpseCarefully =>
      'Registrar el cadáver con más cuidado';

  @override
  String get sceneTwoChoiceInspectDoorCorpse =>
      'Examinar el cadáver junto a la puerta';

  @override
  String get sceneTwoChoiceLeaveBody => 'Dejar el cuerpo';

  @override
  String get sceneTwoSearchCoatOutput =>
      'Deslizas la mano bajo el abrigo. La tela está fría y rígida por la humedad seca.\nTus dedos encuentran un papel doblado.\nUna carta. Abierta muchas veces.';

  @override
  String get sceneTwoReadLetterOutput =>
      'La carta dice:\n\nNo me esperes junto a la plaza. Mi marido cerró la puerta trasera, y el viejo Portforio mira por la ventana incluso cuando duerme.\nSi sigues vivo cuando esto pase, ve al arroyo seco. Donde la piedra se divide, mantente a la derecha hasta el viejo molino. Más allá, el camino baja hacia el Valle.\nNo vengas si toses.\nNo vengas si estuviste en la fila.';

  @override
  String get sceneTwoSearchBootsOutput =>
      'Una de sus botas está suelta.\nCuando tiras de ella, cae un cuchillo corto. No es militar. Tampoco es de cocina. Está demasiado bien escondido para ser casualidad.';

  @override
  String get sceneTwoTakeKnifeOutput =>
      'Lo guardas contigo. Está frío y es más ligero de lo que parece.';

  @override
  String get sceneTwoSearchCorpseCarefullyOutput =>
      'Tienes que darle la vuelta.\nSuena simple hasta que lo intentas. Cuando lo mueves, el olor que sale de la ropa casi te derriba. Esperas a que pase y continúas.\nAlgo se desliza desde debajo de su cuello.\nLo recoges de la piedra. La mitad de un anillo fino, roto por el centro. Como si alguien hubiera partido exactamente una mitad y se hubiera marchado con ella. En el interior solo hay una letra grabada.\nM.\nNo sabes de quién es. No sabes por qué está aquí.\nPero mientras lo sostienes, sientes que importa.';

  @override
  String get sceneTwoDoorCorpsePlaceholder =>
      'Te acercas al cadáver junto a la puerta.\nEsto conduce a la escena 3.';

  @override
  String get sceneThreeTitle => 'Escena 3 - El cadáver junto a la puerta';

  @override
  String get sceneThreeBody =>
      'El segundo cuerpo está sentado junto a la puerta.\nA primera vista parece que solo se apoyó allí para descansar. La cabeza le ha caído sobre el pecho, un brazo cuelga a un lado y el otro está extendido hacia la cerradura.\nSolo cuando te acercas ves con cuánta desesperación debió morir.\nTiene las uñas rotas. En la madera frente a él quedaron marcas cortas y furiosas de arañazos. En un puño aprieta algo con tanta fuerza que la piel alrededor de los dedos se secó en la misma postura.\nEstuvo cerca de la puerta.\nDemasiado cerca para que fuera casualidad.';

  @override
  String get sceneThreeChoiceOpenHand => 'Abrirle la mano';

  @override
  String get sceneThreeChoiceSearchBelt => 'Registrar el cinturón';

  @override
  String get sceneThreeChoiceInspectWire => 'Examinar el alambre doblado';

  @override
  String get sceneThreeChoiceInspectBottle => 'Examinar la botella';

  @override
  String get sceneThreeChoiceDrinkPotion => 'Beber la poción';

  @override
  String get sceneThreeChoiceSavePotion => 'Guardar la poción';

  @override
  String get sceneThreeChoiceSpillPotion => 'Derramar la poción';

  @override
  String get sceneThreeChoiceCraftBobbyPin => 'Fabricar una ganzúa';

  @override
  String get sceneThreeChoiceLeaveBody => 'Dejar el cuerpo';

  @override
  String get sceneThreeOpenHandOutput =>
      'Sus dedos están rígidos alrededor de algo.\nPrimero intentas hacerlo con suavidad, pero el cuerpo muerto no cede. Tienes que doblarle los dedos uno por uno. La piel está fría. Seca.\nCuando por fin le abres la mano, algo metálico cae sobre la piedra.\nLlaves.\nVarias son comunes, de hierro, oscurecidas por la humedad. Una es más pequeña, fina, con una mancha de cera cerca de la punta. Otra tiene un trozo de hilo azul atado a la cabeza.\nNo sabes cuál abre la puerta.';

  @override
  String get sceneThreeSearchBeltOutput =>
      'En el cinturón lleva una bolsa fina de cuero, atada por dentro. Como si no quisiera que alguien la encontrara fácilmente.\nDentro encuentras unas monedas pequeñas, un alambre doblado, un trozo de cera oscura y una pequeña botella de vidrio.\nLa botella está sellada. No tiene marca.\nEl líquido dentro es espeso y casi negro. Cuando lo alzas hacia la luz débil, no brilla como el agua. Se mueve más bien como algo vivo que duerme.';

  @override
  String get sceneThreeInspectWireOutput =>
      'El alambre es fino, pero firme. Un extremo está doblado en un ángulo casi perfecto.\nNo parece algo que se torciera por accidente dentro de una bolsa.';

  @override
  String get sceneThreeInspectBottleOutput =>
      'La botella es pequeña, suficiente para unos tragos. Alrededor del tapón hay cera, aplicada con demasiada torpeza. Como si alguien la hubiera cerrado con prisa.\nLa acercas a la nariz. El olor es amargo. Herbal. Debajo de eso percibes algo metálico.\nNo sabes qué es.\nPero tu cuerpo parece reconocerlo.';

  @override
  String get sceneThreeDrinkPotionOutput =>
      'Quitas la cera con la uña. El olor se vuelve más fuerte en cuanto el tapón se mueve.\nPor un momento el estómago se te contrae tanto que crees que vas a vomitar antes de tragar.\nPero tu mano no se detiene.\nBebes.\nEl sabor es peor que el olor. Amargo, metálico, espeso - como si hubieras tragado tierra empapada en sangre. Cierras los ojos.\nDurante unos instantes, nada.\nEntonces la habitación cambia.\nNo sanas. La debilidad no desaparece. Tu nombre no vuelve. Pero las paredes dejan de nadar. Las sombras se separan. La piedra gana bordes. El aire se vuelve frío en lugar de solo pesado.\nY por primera vez desde que despertaste, sientes que el mundo permanece quieto el tiempo suficiente para mirarlo.';

  @override
  String get sceneThreeSavePotionOutput =>
      'No bebes. Todavía no.\nCierras la botella y la guardas. El hombre junto a ti tenía llaves y no salió. Quizá también tenía una razón para no beber esto.\nLa botella sigue pesada en tu mano durante varios momentos después de esconderla.';

  @override
  String get sceneThreeSpillPotionOutput =>
      'No vas a beber un líquido desconocido encontrado en un hombre muerto.\nLo derramas sobre la piedra. El líquido negro se extiende despacio, más espeso de lo que debería. Un olor amargo, herbal y metálico llena de inmediato la habitación.\nSientes como si acabaras de tirar algo que te pertenecía.\nNo te gusta ese pensamiento.';

  @override
  String get sceneThreeCraftBobbyPinOutput =>
      'Apoyas el cuchillo corto contra el alambre doblado y trabajas con cuidado, calentando la cera entre los dedos hasta que sujeta donde el metal quiere resbalar.\nEl cuchillo se queda contigo. La cera aún puede usarse. El alambre ya no es alambre.\nEs tosco, pero servirá como ganzúa.';

  @override
  String get sceneFourTitle => 'Escena 4 - El cuerpo bajo la mesa';

  @override
  String get sceneFourBody =>
      'Te acercas a la mesa volcada. No cayó por sí sola. La madera está arañada, y el ángulo en que quedó te dice que alguien la arrastró desesperadamente, intentando hacer una barricada, o un escudo. La tela áspera echada sobre el cuerpo bajo la mesa no fue colocada por piedad. Fue arrojada con prisa. Con pánico.\nCuando la apartas, descubres a una mujer. Sus pechos abundantes y sus curvas contrastan de forma aguda, casi dolorosa, con la muerte que llena la habitación. Una idea cínica te cruza la mente: no puedes creer que hicieran falta los sentidos aguzados por la poción para que la notaras. Es mayor que los otros dos, de finales de los treinta o principios de los cuarenta, aunque esta enfermedad tiene la brutal costumbre de robar años antes de robar el aliento.\nNo lleva hábito de monja, pero tampoco los harapos de una campesina común. Alrededor de la cintura tiene una bolsa de tela atada con fuerza. Sus manos están manchadas de jugos amarillos y verdes: lo último que tocó fue vida de las plantas, no manos juntas en oración. No lleva cadena religiosa al cuello, pero en la muñeca tiene un hilo tosco con tres nudos específicos. Algo te dice que no es un simple adorno. Es una marca.';

  @override
  String get sceneFourChoiceInspectFace => 'Examinarle el rostro';

  @override
  String get sceneFourChoiceInspectHands => 'Examinarle las manos';

  @override
  String get sceneFourChoiceTakeCloth => 'Tomar el trozo de tela de su mano';

  @override
  String get sceneFourChoiceSearchPouch => 'Examinar el cinturón y la bolsa';

  @override
  String get sceneFourChoiceInspectPlainKey =>
      'Examinar la llave de hierro común';

  @override
  String get sceneFourChoiceInspectStrangeKey =>
      'Examinar la extraña llave fina';

  @override
  String get sceneFourChoiceApplyBandage => 'Ponerte el vendaje';

  @override
  String get sceneFourChoiceInspectClayBox => 'Examinar la caja de arcilla';

  @override
  String get sceneFourChoiceLeaveBody => 'Dejar el cuerpo';

  @override
  String get sceneFourInspectFaceOutput =>
      'Tiene los ojos entreabiertos, secos y vidriosos. No miran hacia la puerta. Tampoco te miran a ti. Su mirada muerta y fija está clavada en la parte inferior de la mesa volcada, como si hasta el último aliento hubiera intentado esconderse de algo que ya estaba en la habitación.\nSus labios están pálidos, pero limpios. No hay espuma sangrienta como en el desgraciado junto a la pared. Tampoco hay ese negro azulado de muerte alrededor de las uñas como en el de la puerta. Su muerte fue distinta. Quizá más lenta. Quizá simplemente luchó más tiempo antes de que el corazón cediera.';

  @override
  String get sceneFourInspectHandsOutput =>
      'Le tocas las manos. La carne está horriblemente fría y rígida, pero sus manos cuentan una historia. Bajo las uñas no hay suciedad común. Ves corteza de árbol desmenuzada, hojas secas y algo oscuro, resinoso, que desprende un olor acre y herbal cuando acercas los dedos al rostro.\nEn las yemas notas cortes pequeños y precisos. No surgieron en una pelea. Surgieron de un trabajo largo y cuidadoso con una hoja pequeña: cortar hierbas y raíces. Entonces lo notas: el índice y el pulgar de la mano derecha están rígidos en un espasmo mortal alrededor de un pequeño trozo de tela.';

  @override
  String get sceneFourTakeClothOutput =>
      'El espasmo de la muerte es implacable. Tienes que abrirle los dedos por la fuerza, uno a uno, con un leve crujido de articulaciones. A diferencia del hombre junto a la puerta, que aferraba algo solo para sí, su agarre parece distinto. Como si con los últimos restos de fuerza hubiera querido dejar una pista para alguien que vendría después. Alguien que llegaría tarde.\nExtraes un trozo de tela arrugado. Tiene palabras escritas con un pedazo de carbón quemado. Temblorosas, entrecortadas, pero perfectamente claras:\n\n“No es el pozo. No es el aire. Empieza donde la gente llega limpia. -E.”\n\nUn escalofrío te baja por la espalda. La enfermedad... quizá no se propaga por sí sola.';

  @override
  String get sceneFourSearchPouchOutput =>
      'La bolsa de tela áspera está atada alrededor de su cintura. El nudo está tan apretado que la tela se ha hundido en sí misma. Sacas la hoja y cortas el cordón.\nVuelcas el contenido en la palma. Hierbas secas. Trozos de corteza desconocida. Una aguja oxidada e hilo. Una pequeña cuchara de madera. Una caja pesada de arcilla atada con cordel.\nEntonces algo blando cae bajo tus dedos. Un rollo ordenado de tela blanca hervida. Un vendaje. La mirada se te va de inmediato al costado ensangrentado. Es lo bastante largo y limpio para apretar salvajemente la herida, detener el sangrado y devolver movilidad al cuerpo antes de que los músculos se enfríen y se pongan rígidos por completo.\nEn el fondo de la bolsa, tintineando con un sonido sordo, yacen también dos llaves. Una es tosca y arañada. La otra es fina, de un negro apagado e innaturalmente ligera para su tamaño.';

  @override
  String get sceneFourInspectPlainKeyOutput =>
      'Tomas el hierro común. La llave es pesada, forjada de forma basta, con rastros de óxido y moho en las ranuras. Es una llave de trabajo. Usada mil veces, probablemente para un sótano, un almacén o dependencias auxiliares de la iglesia.\nCuando la aprietas en la mano, solo sientes metal frío y muerto. Nada más. En una habitación llena de locura y venenos desconocidos, la simpleza del hierro frío resulta casi consoladora.';

  @override
  String get sceneFourInspectStrangeKeyOutput =>
      'Tocas la llave oscura. No parece acero. No tiene óxido. No tiene humedad. Su superficie es de un negro apagado, mate, como si el propio metal hubiera nacido en la oscuridad.\nEn la cabeza de la llave apenas se distingue un símbolo grabado. Tan superficial que lo habrías pasado por alto si el pulgar no hubiera resbalado justo sobre él. Tres líneas cortas alrededor de un espacio vacío. O eslabones rotos. O un ojo incompleto. No sabes qué es.\nPero mientras pasas el dedo sobre la señal, la mandíbula se te tensa inconscientemente hasta doler. La sangre te golpea los oídos. Durante un instante terrible e irreal, crees oír una voz. No son palabras. Es un ritmo. El pulso de un juramento antiguo, algo que tu cuerpo recuerda instintivamente de algún lugar remoto, aunque tu mente no debe recordarlo.\nEntonces la presión se rompe. Desaparece. Te quedas solo. En la mano sostienes solo una llave y respiras aceleradamente.';

  @override
  String get sceneFourApplyBandageOutput =>
      'Desenrollas la tela limpia y la presionas sobre el corte. Por un instante el dolor te arranca el aire de los pulmones, pero no la sueltas. Aprietas el vendaje todo lo que puedes, de forma brusca, casi salvaje, hasta que la sangre deja de deslizarse por el costado.\nNo es una curación. Ni de cerca. Pero el cuerpo se deshace menos con cada movimiento. Puedes respirar más hondo. Puedes enderezarte un poco más.';

  @override
  String get sceneFourInspectClayBoxOutput =>
      'La caja es pequeña y tosca, hecha de arcilla cocida. La tapa no es una tapa verdadera, sino un trozo de tela sujeto con cordel. Cuando lo quitas, ves dentro una pomada oscura. No es negra. No del todo. Más bien verde parda, con rastros amarillos en el borde, como tierra mezclada con hierbas machacadas. El olor es fuerte. Amargo. Agudo. No es igual que la poción del hombre junto a la puerta.';

  @override
  String get sceneFourChoiceTakeThreeKnotThread =>
      'Tomar el hilo de tres nudos';

  @override
  String get sceneFourTakeThreeKnotThreadOutput =>
      'Retiras con cuidado el hilo áspero de su muñeca. Los tres nudos están apretados de forma irregular, como si los hubieran atado unas manos que sabían qué prometían. No sabes qué significa esa marca, pero no la dejas en la sala de los muertos.';

  @override
  String get sceneFiveTitle => 'Escena 5 - El guardia y la niña';

  @override
  String get sceneFiveForcedBody =>
      'El chirrido de la madera rompiéndose bajo tu hombro aún resuena en el pasillo. Has hecho demasiado ruido.\nUn aire más frío te recibe fuera de la sala inferior, pero no trae alivio. Huele a piedra húmeda, paja vieja y al sudor agrio de un hombre que lleva días sin dormir. Subes un escalón más.\n«No te acerques».\nLa voz es masculina, ronca, tensa como una cuerda a punto de romperse. No te habla a ti. Te mueves hacia la sombra y los ves. Una niña está sentada contra la pared, con las rodillas contra el pecho. Apenas tendrá diez años, pequeña, encogida por el terror. Frente a ella hay un hombre con chaleco de cuero y una marca desvaída de la guardia del pueblo. Tiene un cuchillo en la mano. La hoja está quieta. Pero el hombre tiembla.\nEn los dedos de la niña ves manchas. Amarillas, verdes, oscuras junto a las uñas. El guardia te nota. Se le abren los ojos y el cuchillo se sacude hacia ti.\n«¿Quién eres?»';

  @override
  String get sceneFiveQuietBody =>
      'La puerta queda detrás de ti más silenciosa de lo que debería. Un aire más frío te recibe fuera de la sala inferior, pero no trae alivio. Huele a piedra húmeda, paja vieja y al sudor agrio de un hombre que lleva días sin dormir. Subes un escalón más.\n«No te acerques».\nLa voz es masculina, ronca, tensa como una cuerda a punto de romperse. No te habla a ti. Desde la sombra ves a una niña contra la pared, con las rodillas contra el pecho. Frente a ella hay un hombre con chaleco de cuero y una marca desvaída de la guardia del pueblo. Tiene un cuchillo en la mano. La hoja está quieta. Pero el hombre tiembla.\nEn los dedos de la niña ves manchas. Amarillas, verdes, oscuras junto a las uñas. Todavía no te ha entendido del todo en la oscuridad. Tienes un instante antes de formar parte de la escena.\nEl guardia por fin te ve. El cuchillo se mueve hacia tu pecho.\n«¿Quién eres?»';

  @override
  String get sceneFiveChoiceDontKnow => '«No lo sé.»';

  @override
  String get sceneFiveChoiceWokeBelow => '«Desperté abajo.»';

  @override
  String get sceneFiveChoiceAskChildAction => '«¿Qué hizo la niña?»';

  @override
  String get sceneFiveChoiceDropKnife => '«Baja el cuchillo.»';

  @override
  String get sceneFiveChoiceObserve => 'Callar y observar';

  @override
  String get sceneFiveChoiceAskWhatHappened => '«¿Qué ha pasado?»';

  @override
  String get sceneFiveChoiceInspectChildHand => 'Mirar la mano de la niña';

  @override
  String get sceneFiveChoiceProveOintment =>
      '«Eso no es enfermedad. Es pomada.»';

  @override
  String get sceneFiveChoiceUncertainDisease =>
      '«No es seguro que sea enfermedad.»';

  @override
  String get sceneFiveChoiceShowHealerMessage =>
      'Mostrar el mensaje de la curandera';

  @override
  String get sceneFiveChoiceAskLine => '«¿Estuviste en la fila?»';

  @override
  String get sceneFiveChoiceAskLineContents =>
      'Preguntar qué se repartía en la fila';

  @override
  String get sceneFiveChoiceMentionEleanor => 'Mencionar a Eleanor';

  @override
  String get sceneFiveChoiceShowThread => 'Mostrar el hilo de tres nudos';

  @override
  String get sceneFiveChoiceDrawKnife => 'Sacar el cuchillo';

  @override
  String get sceneFiveChoiceLowerKnife => 'Bajar el cuchillo y seguir hablando';

  @override
  String get sceneFiveChoiceThreatenGuard => 'Amenazar al guardia';

  @override
  String get sceneFiveChoiceAttackGuard => 'Atacar al guardia';

  @override
  String get sceneFiveChoiceSpareGuard => 'Perdonar al guardia';

  @override
  String get sceneFiveChoiceKillGuard => 'Matar al guardia';

  @override
  String get sceneFiveChoiceTakeWeapon => 'Quitarle el arma y dejarlo';

  @override
  String get sceneFiveChoiceGivePotion => 'Darle a Una la poción oscura';

  @override
  String get sceneFiveChoiceLetGuardKillChild =>
      'Dejar que el guardia mate a la niña';

  @override
  String get sceneFiveChoiceHelpGuard => 'Ayudar al guardia';

  @override
  String get sceneFiveChoiceTakeChildAndRun => 'Tomar a la niña y huir';

  @override
  String get sceneFiveChoiceCalmGuard => 'Intentar calmarlo';

  @override
  String get sceneFiveChoiceDuelGuard => 'Batirte con el guardia';

  @override
  String get sceneFiveChoiceManipulateGuard =>
      'Convencerlo de que la enfermedad ya está en él';

  @override
  String get sceneFiveChoiceTradeLoot => 'Cambiar botín por tu vida';

  @override
  String get sceneFiveChoiceAskUnaWhereToGo =>
      'Preguntar a Una por los caminos cercanos';

  @override
  String get sceneFiveChoiceTravelWithUna => 'Llevar a Una contigo';

  @override
  String get sceneFiveChoiceLeaveUnaBehind => 'Dejar a Una atrás';

  @override
  String get sceneFiveChoiceAskGuardWhereToGo =>
      'Preguntar qué hay más allá del pueblo';

  @override
  String get sceneFiveChoiceLeaveUnaWithGuard => 'Dejar a Una con el guardia';

  @override
  String get sceneFiveChoiceLeaveAlone => 'Marcharte';

  @override
  String get sceneFiveChoiceLeave => 'Marcharte';

  @override
  String get sceneFiveDontKnowOutput =>
      'Las palabras suenan más tontas cuando las dices en voz alta. El guardia te mira durante varios instantes. Luego suelta una risa seca y muerta.\n«¿No lo sabes?»\nEl cuchillo no se aparta de la niña.\n«Qué suerte.»\nLa niña te mira por primera vez. No como una salvación. Más bien como lo último que apareció antes del final.';

  @override
  String get sceneFiveWokeBelowOutput =>
      'El rostro del guardia cambia antes de que logre contenerlo.\n«¿En la sala inferior?»\nMira tu ropa. Tus manos. La sangre bajo las uñas, si todavía se ve.\n«Abajo no dejaban vivos.»\nLa niña susurra:\n«Eleanor bajó allí.»\nEl guardia le lanza una mirada:\n«Calla.»';

  @override
  String get sceneFiveAskChildActionOutput =>
      '«¿Qué hizo la niña?»\nEl guardia mira a la niña.\n«Todavía nada.»\nPor un instante parece que va a detenerse ahí.\nLuego dice:\n«Ese es el problema.»\nLa niña niega con la cabeza.\n«No estoy enferma.»\nÉl: «Mostraste la mano.»\nElla: «Es de la pomada.»\nÉl: «De la enfermedad.»\nElla: «Eleanor puso-»\nÉl: «Eleanor está muerta.»\nLa niña calla como si la hubiera golpeado.\n«Una niña aquí, o todo el pueblo allí fuera. Así se elige cuando ya no quedan personas buenas.»';

  @override
  String get sceneFiveDropKnifeOutput =>
      '«Baja el cuchillo.»\nEl guardia se ríe. No porque le haga gracia.\n«Las órdenes suenan mejor en boca de un hombre que no parece recién salido de una tumba.»\nEl cuchillo se alza un poco.\nNo hacia ti.\nHacia la niña.\n«Alto. Ni un paso más.»';

  @override
  String get sceneFiveObserveOutput =>
      'No dices nada.\nObservas.\nEl guardia está más cerca de la niña que de ti. Si corres, llegarás tarde, salvo que él dude.\nY duda.\nSe le nota en el hombro. En la forma de tener el cuchillo listo sin haberlo usado todavía.\nLa niña sostiene la mano izquierda contra el vientre. Las manchas oscuras no están por todas partes. Se concentran alrededor de un arañazo en la muñeca.\nNo es así como se veían los muertos de abajo. O al menos eso esperas.';

  @override
  String get sceneFiveAskWhatHappenedOutput =>
      '«¿Qué ha pasado?»\nEl guardia mira un instante hacia las escaleras, como si todo el pueblo siguiera esperando detrás.\n«Lo mismo que pasa en todas partes cuando la gente entiende que nadie vendrá.»\nSu voz es plana, pero la mano no se queda quieta.\n«Primero tosían. Luego mentían diciendo que no era nada. Luego empezaron a caer.»';

  @override
  String get sceneFiveInspectChildHandOutput =>
      'Le miras la mano.\nUna intenta esconderla, pero no tiene dónde.\nEn la muñeca tiene un arañazo. Poco profundo, pero feo. Alrededor hay manchas oscuras. Amarillentas en los bordes, verde pardas cerca de los dedos.\nEl guardia ve enfermedad.\nTú ves una posibilidad.\nSi viste la pomada de Eleanor, la posibilidad se vuelve más afilada. El recuerdo de la caja de arcilla. El olor amargo. Una mancha en tu yema. Las manos de Eleanor.\nLos mismos colores.';

  @override
  String get sceneFiveProveOintmentHealerOutput =>
      '«Eso no es enfermedad.»\nEl guardia te mira como si lo hubieras insultado.\n«No te hagas el listo. He visto lo que hace la enfermedad.»\n«Sé cómo se ve.»\nSeñalas la mano de la niña.\n«Vi las mismas manchas en la mujer de abajo. En la curandera. En sus dedos. En su bolsa había una caja de arcilla con una pomada amarga, verde parda. La pomada se pone sobre heridas. Por eso sus dedos eran así.»\nEl guardia no baja el cuchillo. Pero por primera vez no mira a la niña. Mira la mano.\nUna gira despacio la muñeca. Bajo la mancha oscura se ve un arañazo.\nNo una erupción.\nUna herida.\n«Te lo dije...», susurra.\nEl guardia cierra los ojos. Lo que cruza su rostro no es alivio. Parece más bien un hombre al que acaban de quitarle la justificación.';

  @override
  String get sceneFiveProveOintmentEleanorOutput =>
      '«Eso no es enfermedad.»\nEl guardia te mira como si lo hubieras insultado.\n«No te hagas el listo. He visto lo que hace la enfermedad.»\n«Sé cómo se ve.»\nSeñalas la mano de la niña.\n«Vi las mismas manchas en Eleanor. En sus dedos. En su bolsa había una caja de arcilla con una pomada amarga, verde parda. La pomada se pone sobre heridas. Por eso sus dedos eran así.»\nEl guardia no baja el cuchillo. Pero por primera vez no mira a la niña. Mira la mano.\nUna gira despacio la muñeca. Bajo la mancha oscura se ve un arañazo.\nNo una erupción.\nUna herida.\n«Te lo dije...», susurra.\nEl guardia cierra los ojos. Lo que cruza su rostro no es alivio. Parece más bien un hombre al que acaban de quitarle la justificación.';

  @override
  String get sceneFiveUncertainDiseaseOutput =>
      'El guardia se vuelve hacia ti.\n«¿No es seguro?»\nLa voz se le quiebra.\n«Nada es seguro. El pozo no era seguro. La iglesia no era segura. Gente que ayer comió en mi mesa esta mañana tenía la boca negra.»\nUna se encoge aún más.\nEl guardia continúa en voz más baja:\n«No puedo esperar a la certeza.»';

  @override
  String get sceneFiveShowHealerMessageOutput =>
      'Sacas el trozo de tela de la bolsa.\n«Esto estaba con la mujer de abajo. Con la curandera.»\nEl guardia se sobresalta, pero no se acerca.\nLees en voz alta:\n«No es el pozo. No es el aire. Empieza donde la gente llega limpia.»\nLas palabras permanecen en el pasillo más de lo debido.\nEl guardia traga saliva.\n«Escribía de todo al final.»\nPero el cuchillo baja un dedo. Solo un dedo. Lo suficiente para saber que te ha oído.';

  @override
  String get sceneFiveShowHealerMessageEleanorOutput =>
      'Sacas el trozo de tela de la bolsa.\n«Esto estaba con Eleanor.»\nEl guardia se sobresalta, pero no se acerca.\nLees en voz alta:\n«No es el pozo. No es el aire. Empieza donde la gente llega limpia.»\nLas palabras permanecen en el pasillo más de lo debido.\nEl guardia traga saliva.\n«Escribía de todo al final.»\nPero el cuchillo baja un dedo. Solo un dedo. Lo suficiente para saber que te ha oído.';

  @override
  String get sceneFiveAskLineOutput =>
      '«¿Estuviste en la fila?»\nUna te mira.\n«¿Qué fila?»\nNo sabes por qué esa frase te resulta conocida.\nNo vengas si estuviste en la fila.\n«En la iglesia. En la plaza. Donde la gente esperaba.»\nEl guardia se pone rígido.\nUna niega con la cabeza.\n«Eleanor no me dejó. Dijo que los niños no debían estar allí.»\nEl guardia susurra:\n«Miente.»\nPero no suena seguro.';

  @override
  String get sceneFiveAskLineContentsOutput =>
      '«¿Qué se repartía en la fila?»\nEl guardia te mira demasiado tiempo.\n«Agua. Pan. Bendición. Mentiras. Lo que te sea más fácil tragar.»\n«¿Quién estaba allí?»\n«Todos.»\nLuego mira a la niña.\n«Casi todos.»\nUna dice en voz baja:\n«Eleanor me dijo que no fuera.»\nEl rostro del guardia se deforma.\nNo de rabia.\nDe recuerdo.';

  @override
  String get sceneFiveMentionEleanorOutput =>
      '«Eleanor estaba abajo.»\nEl guardia no responde de inmediato.\nPero Una levanta la cabeza.\n«¿La vio?»\nNo sabes si es mejor decir la verdad.\n«Sí.»\nUna traga lágrimas que no llegaron a salir.\n«¿Está...?»\nNo termina la pregunta.\nEl guardia termina por ella.\n«Muerta.»\nUna se encoge como si el golpe llegara tarde.\nEl guardia no la mira mientras habla.\n«Le dije que no bajara. Le dije que ya no quedaba nadie a quien curar abajo.»\nSe detiene.\n«No escuchó.»\nPor primera vez no suena furioso. Suena como un hombre que ya perdió esa discusión.\nUna susurra:\n«Me ayudaba.»\nEl guardia mira su mano, luego el cuchillo en la suya.\n«Ayudaba a todos.»\nLuego, más bajo:\n«Y por eso acabó abajo.»';

  @override
  String get sceneFiveShowThreadOutput =>
      'Sacas el hilo de tres nudos.\nUna lo ve al instante.\n«¿Dónde lo encontraste?»\nNo pregunta como alguien que quiere el objeto. Pregunta como alguien que teme la respuesta.\n«Estaba con la curandera.»\nEl guardia mira el hilo y por primera vez ves en sus ojos algo que no es miedo.\nCulpa.\n«Lo llevaba cuando prometía a alguien que no se rendiría.»';

  @override
  String get sceneFiveShowThreadEleanorOutput =>
      'Sacas el hilo de tres nudos.\nUna lo ve al instante.\n«¿Dónde lo encontraste?»\nNo pregunta como alguien que quiere el objeto. Pregunta como alguien que teme la respuesta.\n«Estaba con Eleanor.»\nEl guardia mira el hilo y por primera vez ves en sus ojos algo que no es miedo.\nCulpa.\n«Lo llevaba cuando prometía a alguien que no se rendiría.»';

  @override
  String get sceneFiveDrawKnifeOutput =>
      'La mano se te va al cuchillo.\nNo es del todo decisión tuya.\nEl guardia lo ve.\nClaro que lo ve. La gente que sobrevive lo suficiente para llevar armas siempre mira las manos.\n«No», dice.\nNo es una súplica.\nUna advertencia.\nUna deja de llorar.';

  @override
  String get sceneFiveLowerKnifeOutput =>
      'Bajas lentamente el cuchillo. No lo bastante para que lo olvide. Lo bastante para que la niña vuelva a respirar.\nEl guardia no baja su hoja, pero sus ojos pasan de tu mano a tu rostro.\nLa conversación aún no está muerta.';

  @override
  String get sceneFiveThreatenGuardOutput =>
      '«Apártate de ella.»\nEl guardia mira tu cuchillo.\nLuego tu cara.\nQuizá ve enfermedad. Quizá a un hombre que no sabe quién es.\nQuizá algo peor: un hombre al que le falta una razón para detenerse.\n«¿Me matarás por una niña que puede matar al pueblo?»\n«Quizá.»\nLa palabra sale con demasiada facilidad.\nEl guardia se mueve medio paso.\nNo porque lo hayas convencido. Porque cree que estás lo bastante vacío para hacerlo.';

  @override
  String get sceneFiveAttackGuardOutput =>
      'No esperas más.\nVas hacia él.\nEl guardia reacciona rápido, pero cansado. Su primer movimiento es militar. El segundo, enfermo.\nAhí está la diferencia.\nLe agarras la mano del cuchillo. Ambos chocáis contra la pared. El dolor te corta el hombro. Es más débil de lo que parece, pero tú no eres tan fuerte como quisieras.\nUna grita.\nAl final el guardia queda en el suelo, desarmado.\nVivo.\nPor ahora.';

  @override
  String get sceneFiveSpareGuardOutput =>
      'Podrías rematarlo.\nÉl lo sabe.\nUna lo sabe.\nEn lugar de eso, empujas el cuchillo lejos de su mano.\n«No te levantes.»\nEl guardia permanece en el suelo, respirando entre dientes.\nPor un momento crees que discutirá. Luego mira a Una, el cuchillo, la sangre en su manga, y algo en él elige por fin la vergüenza antes que el deber.\nRetrocede, consigue ponerse en pie y huye por el pasillo sin su arma.\nEntonces solo quedáis Una y tú.';

  @override
  String get sceneFiveKillGuardOutput =>
      'No gastas palabras en discutir. Avanzas.\nLa hoja entra con suavidad, con esa resistencia cálida y enfermiza que recuerda lo blando que es en realidad el cuerpo humano. El guardia suelta un aliento breve y cortado, como si quisiera preguntarte algo, y se desploma en la paja. Tu mano está caliente con su sangre.\nMientras limpias el cuchillo en tu camisa, comprendes que Una no grita. No llora. Eso es lo que te hiela. Está sentada en un rincón, mirándote con un vacío absoluto en los ojos. Acaba de aprender la peor lección de este lugar: salvador y verdugo pueden tener el mismo rostro.';

  @override
  String get sceneFiveTakeWeaponOutput =>
      'De una patada apartas su arma y luego la recoges. El guardia queda en el suelo, doblado alrededor de su propia respiración.\nNo lo matas.\nNo lo ayudas.\nLo dejas con vida suficiente para recordar que pudiste elegir otra cosa.\nÉl entiende la forma de esa misericordia. Sin cuchillo, sin autoridad, sin una niña a la que amenazar.\nSe levanta torpemente y huye antes de que cambies de opinión.\nEntonces solo quedáis Una y tú.';

  @override
  String get sceneFiveGivePotionOutput =>
      'Sacas la botella oscura. El líquido del interior es pesado, opaco. El guardia levanta la hoja al instante, listo para saltar.\n«¿Qué es eso? ¿Qué le das?»\n«No lo sé», respondes con honestidad, mientras tus dedos aprietan el vidrio frío.\nEs la respuesta más sincera que tienes.\n«Quizá medicina. Quizá veneno.»\nUna mira la botella. En sus ojos no hay miedo a la muerte, solo el brillo febril de los niños que vieron demasiado pronto el fin. Esperanza. Se inclina y traga unas gotas.\nLos primeros segundos son silencio. Nada. Entonces la niña empieza a toser, urgente y profundo. El guardia maldice y avanza para apuñalarte, pero Una alza una mano, luchando por aire.\n«Espera... espera...», dice.\nLa tos se rompe, cambia de tono. Más superficial. Menos aguda. La niña respira una vez, luego otra, más limpia. El temblor de sus hombros se apaga lentamente.\nMiras la botella en tu mano. Lo que hay dentro tiene poder sobre este cuerpo. Pero saberlo no te trae paz.';

  @override
  String get sceneFiveLetGuardKillChildOutput =>
      'No te mueves.\nEso también es una elección.\nSolo no hagas ruido mientras ocurre.\nEl guardia espera un instante más. Quizá te da una última oportunidad para detenerlo. Quizá se da a sí mismo una última oportunidad para desistir.\nLuego se inclina hacia la niña.\nNo miras.\nPero oyes suficiente.\nCuando se endereza, su rostro está vacío.\n«Una niña», dice.\nNo sabes si habla contigo, consigo mismo o con Dios.\n«Una niña o todo el pueblo allí fuera.»';

  @override
  String get sceneFiveHelpGuardOutput =>
      '«Tienes razón.»\nLas palabras salen más tranquilas de lo que esperabas.\nEl guardia te mira como si le hubieras quitado parte del peso de los hombros.\nUna empieza enseguida a negar con la cabeza.\n«No estoy enferma.»\nNo la miras mucho tiempo.\nSi la miras lo bastante, quizá se vuelva más difícil.\nEl guardia dice:\n«Sujétala.»\nY entonces aprendes algo sobre ti: puedes.\nDespués, los dos permanecéis en un silencio casi formal.\n«Fue misericordia», dice él.\nAmbos sabéis que necesita que estés de acuerdo.\n«Fue supervivencia», respondes en cambio.\nEso le ayuda más. La misericordia exige un alma limpia. La supervivencia solo exige que alguien siga respirando.\nAsiente una vez, y una fraternidad terrible pasa entre vosotros.';

  @override
  String get sceneFiveTakeChildAndRunOutput =>
      'No intentas convencerlo.\nNo intentas vencer.\nSolo eliges el momento en que mira su mano en vez de la tuya.\nTe mueves.\nAgarras a Una por el hombro y la arrastras hacia ti. El guardia ataca, pero llega medio aliento tarde.\nEso es todo lo que tienes.\nMedio aliento.\nSuficiente para pasar junto a él.\nSuficiente para que Una grite.\nSuficiente para que ambos corráis por el pasillo sin plan.\nDetrás de ti el guardia grita:\n«¡Devuélvela! ¡Si cruza el camino, los muertos la seguirán!»';

  @override
  String get sceneFiveCalmGuardOutput =>
      'El guardia baja lentamente el cuchillo.\nNo del todo.\nPero lo suficiente para que Una respire por primera vez hasta el fondo.\n«No puedo dejarla ir», dice.\n«Puedes mantenerla con vida», respondes.\nNo es lo mismo que libertad. Esta noche basta.\nÉl mira la pomada de Eleanor en tu mano. Luego el arañazo de Una. Luego la puerta de la sala inferior de donde saliste.\n«Estuviste abajo», dice.\n«Sí.»\n«Y saliste.»\nMira a Una durante largo rato, como si volviera a ver una niña en vez de una sentencia.\n«La llevaré al almacén trasero», dice. «Sin multitud. Sin fila. Sin sacerdote de manos limpias. Si empeora, lo sabré. Si no... recordaré este minuto toda la vida.»\nUna no lo perdona. Todavía no. Pero deja de encogerse ante el cuchillo.';

  @override
  String get sceneFiveGuardKillsYouOutput =>
      'Te mueves demasiado pronto.\nEl guardia lleva días con miedo. El miedo es más rápido que la piedad.\nSu cuchillo encuentra el punto débil bajo tus costillas antes de que tu mano termine su promesa. El pasillo se dobla hacia dentro. Una grita una vez, muy lejos.\nLa piedra sube hacia tu mejilla. Aire frío. Olor a paja. Luego incluso eso desaparece.';

  @override
  String get sceneFiveTakeChildAndRunFailedOutput =>
      'Agarras a Una y corres.\nDurante tres pasos casi funciona.\nEntonces el costado herido se abre con calor y la pierna te falla. El guardia te alcanza antes de que el pasillo se convierta en escape. Su hoja cae una vez, dura y segura.\nLa oscuridad se cierra antes de que el grito de Una pueda convertirse en un nombre. No vuelve a abrirse.';

  @override
  String get sceneFiveDuelGuardOutput =>
      'Esta vez tu cuerpo obedece.\nLa poción mantiene quietas las paredes. El vendaje mantiene cerrado tu costado. El cuchillo en tu mano es feo, corto, suficiente.\nEl guardia ataca como un hombre que ya hizo lo imperdonable y no soporta un testigo. Os encontráis en el paso estrecho. Acero contra acero. Hombro contra piedra. El dolor se abre blanco y caliente, pero sigues en pie.\nCuando termina, él está en el suelo y no se levanta. La niña ya está muerta. La victoria no tiene un lugar limpio donde quedarse.';

  @override
  String get sceneFiveCalmGuardFailedOutput =>
      'Intentas frenar la sala con palabras.\n«Escúchame. Piensa. Es una niña.»\nDurante un latido el guardia escucha de verdad. Eso lo hace peor. Ves al hombre dentro de él tender la mano hacia el mundo como era antes.\nEntonces Una tose.\nSolo una vez.\nEl guardia se rompe.\nCuando te mueves, la decisión ya ha cruzado el espacio entre ellos. Cuando se vuelve hacia ti, el cuchillo está rojo y su rostro destruido.\n«Debiste detenerme», dice.\nLuego sus ojos se afilan.\n«Ahora también tengo que detenerte a ti.»';

  @override
  String get sceneFiveManipulateGuardOutput =>
      'Miras la sangre en su manga y luego el temblor de su mandíbula.\n«Ya está en ti», dices.\nEl guardia se queda inmóvil.\n«La tocaste. Respiraste junto a ella. Estuviste en la fila con los demás, ¿verdad?»\nNo dice nada. Es suficiente.\nBajas la voz hasta que casi parece amable.\n«Si sales, la llevas contigo. Si vives, te conviertes en lo que la mataste para impedir.»\nEl guardia mira sus propias manos. Lo que lo sostenía se suelta. Gira el cuchillo hacia dentro antes de que el valor lo abandone.\nSobrevives porque entendiste qué miedo era mayor.';

  @override
  String get sceneFiveTradeLootOutput =>
      'Abres la mano y ofreces lo poco que los muertos te dejaron.\n«Tómalo. Déjame salir. Dite que nunca estuve aquí.»\nEl guardia mira el pago con asco, luego hambre, luego cansancio.\n«Vete», dice. «Antes de que recuerde qué clase de hombre se supone que debo ser.»\nDetrás de él, el pasillo está demasiado callado. Algunos tratos te dejan vivo y aun así cuestan demasiado.';

  @override
  String get sceneFiveAskUnaWhereToGoOutput =>
      '«¿Adónde te dijo Eleanor que fueras?»\nUna se limpia la cara con el dorso de la muñeca. Nota las manchas y vuelve a esconder la mano.\n«Al viejo molino», dice. «Sigue el arroyo seco hasta donde la piedra se parte, y luego a la derecha. Eleanor dijo que allí todavía hay gente que pregunta antes de matar. Más allá del molino, el camino baja hacia el Valle.»\nNo es consuelo. Es dirección.';

  @override
  String get sceneFiveTravelWithUnaOutput =>
      '«Ven conmigo.»\nUna te estudia como una puerta que podría cerrarse desde cualquier lado.\n«No sabes adónde vas», dice.\n«No.»\nDespués de un momento se pone en pie de todos modos.\nSus dedos pequeños agarran el borde de tu manga, no tu mano. Confianza, pero todavía no calor. Juntos dejáis atrás el pasillo inferior.';

  @override
  String get sceneFiveLeaveUnaBehindOutput =>
      'Te agachas para que no tenga que mirar hacia arriba a otro adulto armado.\n«Ve al arroyo seco. No tomes el camino. Si alguien pregunta, Eleanor te envió.»\nUna espera el resto. No hay resto.\n«¿Me dejas?»\nLa respuesta pesa demasiado para vestirla de bondad.\n«Sí.»\nAsiente una vez, con la terrible práctica infantil de aceptar lo inaceptable, y se desliza sola hacia la oscuridad.';

  @override
  String get sceneFiveAskGuardWhereToGoOutput =>
      '«¿Qué hay fuera?»\nEl guardia se pasa una mano temblorosa por la boca.\n«El camino está vigilado. La plaza es peor. Si te queda juicio, toma el arroyo seco detrás de la curtiduría. Cuando las piedras se partan, mantente a la derecha. El viejo molino es más seguro. No seguro. Más seguro. Más allá, la tierra baja hacia el Valle.»\nSaca una pequeña ficha de cuero del cinturón.\n«Muestra esto antes de hablar. Quizá te compre tres respiraciones.»';

  @override
  String get sceneFiveAskGuardWhereToGoChildDeadOutput =>
      '«¿Qué hay fuera?»\nEl guardia mira hacia el cuerpo y responde porque hablar es más fácil que mirar.\n«El camino está vigilado. La plaza es peor. Toma el arroyo seco detrás de la curtiduría. En la división, a la derecha. El viejo molino si quieres gente que aún finge que las reglas importan. Más allá empieza el camino al Valle.»\nTe lanza una ficha del pueblo.\n«Tómala. No quiero que nada de este lugar me toque.»';

  @override
  String get sceneFiveLeaveUnaWithGuardOutput =>
      'Dejas a Una con la única persona aquí que aún quiere responder por lo que ocurra después.\nEl guardia aparta la mano del cuchillo antes de arrodillarse.\n«No te tocaré», le dice. «No a menos que me lo pidas.»\nUna no responde.\nEntras solo en el pasillo más frío, llevando direcciones, duda y el sonido de una niña decidiendo si la supervivencia puede tener testigos.';

  @override
  String get sceneFiveLeaveAloneOutput =>
      'Aquí ya no queda nada que pueda repararse permaneciendo quieto.\nTomas el camino que mencionaron los vivos y que los muertos no pudieron. Detrás de ti, la sala inferior, el guardia y la niña se vuelven un solo peso en la oscuridad.\nDelante espera el arroyo seco.';

  @override
  String get mpTravelTitle => 'Viaje - Salir del pueblo';

  @override
  String get mpTravelBody =>
      'El pueblo se deshace detrás de ti en pedazos: una línea de tejados, una lámpara muerta, el último olor agrio de humo y paja enferma.\nPor primera vez desde que despertaste, ninguna puerta te mantiene quieto.\nEso no vuelve abierto al mundo. Solo más grande.\nEl arroyo seco te da una dirección útil: primero el viejo molino. Más allá espera el Valle, y más allá del Valle, si el camino aguanta, una villa más grande con calles de verdad.';

  @override
  String get mpTravelChoiceMainRoad => 'Seguir el camino principal';

  @override
  String get mpTravelChoiceDryCreek => 'Tomar el arroyo seco';

  @override
  String get mpTravelChoiceOldMill => 'Ir al viejo molino';

  @override
  String get mpTravelChoiceValley => 'Ir hacia el Valle';

  @override
  String get mpTravelMainRoadOutput =>
      'Eliges el camino porque los caminos prometen sentido: marcas de ruedas, viejos hitos, la idea de que la gente alguna vez esperaba llegar a alguna parte.\nTambién es el lugar más fácil de vigilar.\nCada paso se siente visible.';

  @override
  String get mpTravelDryCreekOutput =>
      'Dejas el camino y sigues el lecho del arroyo seco. Las piedras se mueven bajo tus botas. Las raíces de espino arañan tus tobillos.\nNingún carro podría pasar por aquí. Ninguna multitud elegiría esta dirección.\nEs la primera misericordia que el lugar te ofrece.';

  @override
  String get mpTravelOldMillOutput =>
      'Giras hacia el viejo molino porque ya no tiene sentido dispersar el camino en posibilidades. Si el guardia o Una dijeron la verdad, allí todavía hay gente que hace preguntas antes de matar extraños.\nNo es mucho.\nEsta noche, casi parece civilización.\nDespués del molino, el sendero se estrecha hacia el Valle. Más allá del Valle debería haber una villa más grande, casi una pequeña ciudad, con muros, comercio y suficiente ruido para que un extraño desaparezca.';

  @override
  String get mpTravelValleyOutput =>
      'Tomas el camino que baja hacia el Valle.\nQuizá un peligro con nombre sea mejor que uno sin nombre.\nO quizá solo estés cansado de obedecer a gente que sobrevivió temiéndolo todo.';

  @override
  String get sceneSixTitle => 'Escena 6 - El viejo molino';

  @override
  String get sceneSixBodyWithUna =>
      'El arroyo seco te saca del pueblo como una vieja cicatriz.\nYa no corre agua por él. Solo piedras pálidas, barro agrietado y hierbas delgadas que aprendieron a vivir sin misericordia. Cuanto más avanzas, más se apaga el pueblo detrás de ti. No más seguro. Solo más lejos.\nEntonces ves el molino.\nEstá torcido al borde del cauce, medio hundido en la tierra, con su gran rueda de madera congelada en su sitio. El musgo crece entre las tablas. Una de las aspas se ha soltado y cuelga como un ala rota. Todo el edificio se inclina hacia el agua que ya no está, como si aún escuchara un sonido que ha olvidado.\nDe dentro llega un olor.\nNo podredumbre.\nHarina.\nGrano viejo. Madera húmeda. Hierbas amargas secándose en algún lugar oscuro.\nUna se detiene a tu lado. Su mano está caliente cuando roza tu manga.\n«No me gusta este lugar», susurra.\nAntes de que respondas, una voz habla desde la puerta del molino.\n«No debería gustarte.»\nUna anciana está en el umbral con un arco corto en la mano. Todavía no te apunta. Eso casi lo empeora. Tiene el pelo gris, atado con hilo negro. Del cuello le cuelga un pequeño amuleto de hueso, pulido por años de dedos nerviosos. Sus ojos pasan de tu cara a tus manos, luego a la niña.\nY vuelven a tu cara.\nLa anciana se queda inmóvil.\n«No», dice en voz baja.\nEl arco baja un dedo.\nEsperas.\nTe mira como si tu rostro hubiera abierto una herida antigua.\n«Estás muerto.»';

  @override
  String get sceneSixBodyAlone =>
      'El arroyo seco te saca del pueblo como una vieja cicatriz.\nYa no corre agua por él. Solo piedras pálidas, barro agrietado y hierbas delgadas que aprendieron a vivir sin misericordia. Cuanto más avanzas, más se apaga el pueblo detrás de ti. No más seguro. Solo más lejos.\nEntonces ves el molino.\nEstá torcido al borde del cauce, medio hundido en la tierra, con su gran rueda de madera congelada en su sitio. El musgo crece entre las tablas. Una de las aspas se ha soltado y cuelga como un ala rota. Todo el edificio se inclina hacia el agua que ya no está, como si aún escuchara un sonido que ha olvidado.\nDe dentro llega un olor.\nNo podredumbre.\nHarina.\nGrano viejo. Madera húmeda. Hierbas amargas secándose en algún lugar oscuro.\nEl molino observa el cauce vacío como un depredador paciente.\nTe acercas solo.\nAntes de llegar a la puerta, una voz corta el silencio.\n«No debería gustarte.»\nUna anciana está en el umbral con un arco corto en la mano. Todavía no te apunta. Eso casi lo empeora. Tiene el pelo gris, atado con hilo negro. Del cuello le cuelga un pequeño amuleto de hueso, pulido por años de dedos nerviosos.\nSus ojos te recorren con cuidado.\nTu cara.\nTus manos.\nEl camino detrás de ti.\nY vuelven a tu cara.\nLa anciana se queda inmóvil.\n«No», dice en voz baja.\nEl arco baja un dedo.\nEsperas.\nTe mira como si tu rostro hubiera abierto una herida antigua.\n«Estás muerto.»';

  @override
  String get sceneSixChoiceReassureUna => 'Tranquilizar a Una';

  @override
  String get sceneSixChoiceHeardThatToday => '«Eso ya lo he oído hoy.»';

  @override
  String get sceneSixChoiceAskFearMemory =>
      '«¿Qué temes exactamente que recuerde?»';

  @override
  String get sceneSixChoiceWhoAreYou => '«¿Quién eres?»';

  @override
  String get sceneSixChoiceKnewEleanor => '«¿Conocías a Eleanor?»';

  @override
  String get sceneSixChoiceShowThread =>
      'Mostrar a Mara el hilo con tres nudos';

  @override
  String get sceneSixChoiceAskAboutSelf => '«¿Qué sabes de mí?»';

  @override
  String get sceneSixChoiceWhySaveMe => '«¿Por qué haría eso?»';

  @override
  String get sceneSixChoiceAskSickness => 'Preguntar por la enfermedad';

  @override
  String get sceneSixChoiceSheChoseAnotherPath => '«Eligió otro camino.»';

  @override
  String get sceneSixChoiceHelpMeHelpHer =>
      '«Ayúdame, y quizá aún pueda ayudarla.»';

  @override
  String get sceneSixChoiceEnterMill => 'Entrar en el molino';

  @override
  String get sceneSixChoiceExitMill => 'Volver afuera';

  @override
  String get sceneSixChoiceKillRatWithKnife =>
      'Matar a la rata gigante con el cuchillo';

  @override
  String get sceneSixChoiceKillRatUnarmed =>
      'Matar a la rata gigante con las manos';

  @override
  String get sceneSixChoiceAskSoundBelow => 'Preguntar por el sonido de abajo';

  @override
  String get sceneSixChoiceAskForestWarning =>
      'Preguntar que espera detras del molino';

  @override
  String get sceneSixChoiceTakeFeverbark =>
      'Cortar corteza de fiebre bajo la rueda';

  @override
  String get sceneSixChoiceTakeSilverYarrow =>
      'Recoger milenrama plateada junto a la compuerta';

  @override
  String get sceneSixChoiceBoilCleanCloth =>
      'Hervir tela limpia en agua amarga';

  @override
  String get sceneSixChoicePrepareRemedy =>
      'Preparar el remedio de agua amarga';

  @override
  String get sceneSixChoiceFollowForestPath =>
      'Seguir el sendero de Eleanor detras del molino';

  @override
  String get sceneSixChoiceBackAwayFromBear => 'Alejarse lentamente del oso';

  @override
  String get sceneSixChoiceDriveOffBear =>
      'Sacar el cuchillo y ahuyentar al oso';

  @override
  String get sceneSixChoiceInspectCaveMouth =>
      'Inspeccionar la boca oculta de la cueva';

  @override
  String get sceneSixChoiceEnterCave => 'Entrar en la cueva';

  @override
  String get sceneSixChoiceOpenCaveCache => 'Abrir el cofre hinchado';

  @override
  String get sceneSixChoiceLeaveForValley =>
      'Continúa desde la cueva hacia el Valle';

  @override
  String get sceneSixReassureUnaOutput =>
      'Bajas la voz antes de que la anciana robe el momento.\n«Quédate cerca. No voy a dejarte aquí.»\nUna no responde, pero su mano vuelve a encontrar tu manga y la sujeta con más propósito que miedo.';

  @override
  String get sceneSixHeardThatTodayOutput =>
      'La mujer no sonríe.\n«Entonces la gente se está volviendo más valiente con la verdad.»\nSus ojos se estrechan.\n«No me recuerdas.»\nNo es una pregunta.\nNo dices nada.\nEscupe a un lado, pero no con ira. Con miedo.\n«Por supuesto que no.»';

  @override
  String get sceneSixFearMemoryUnlockedOutput =>
      'Algo en su reacción no encaja.\nNo teme lo que eres.\nTeme lo que podrías recordar.';

  @override
  String get sceneSixAskFearMemoryOutput =>
      'La mandíbula de Mara se tensa.\n«Lo mismo que hizo que Eleanor te trajera aquí medio muerto y me rogara que te escondiera. Lo mismo que hizo que hombres con marcas de iglesia registraran el arroyo durante tres noches.»\nMira hacia el molino.\n«La memoria no es misericordia. No la tuya.»';

  @override
  String get sceneSixWhoAreYouOutput =>
      '«Mara», dice. «Viuda del molino. Guardiana de puertas que nadie admite que existen.»\nVuelve a levantar el arco, pero su brazo ha perdido parte de la certeza.\n«Y a ti te trajeron aquí una vez. De noche. Envuelto en una capa. Sangrando a través de ella.»\nAlgo se tensa detrás de tus ojos.\nNo un recuerdo.\nLa forma de uno.\n«¿Quién me trajo?»\nLa boca de Mara se endurece.\n«Eleanor.»';

  @override
  String get sceneSixMaraAsksWhereUnaOutput =>
      'Solo entonces Mara mira más allá de ti, hacia el camino vacío. No como quien espera compañía, sino como quien cuenta quién falta.\n«¿Y dónde está Una?»\nEl nombre de la niña en sus labios detiene tu siguiente pregunta.\n«Eleanor le dijo que viniera al molino si empezaba la fiebre. Debería estar contigo.»\nEl arco no se levanta, pero los dedos de Mara se tensan a su alrededor.\n«¿Dónde está la niña?»';

  @override
  String get sceneSixKnewEleanorOutput =>
      'Al oír ese nombre, el rostro de Mara cambia.\nPor un momento no es la mujer del arco. Solo es vieja.\n«¿Conocerla?» dice Mara. «Esa mujer abrió mi puerta a patadas dos veces en un invierno, robó mi último vendaje limpio, llamó asquerosa a mi sopa y volvió tres días después con sal porque decía que la culpa sabe mejor sazonada.»\nMara vuelve a mirar tu ropa.\n«Si Eleanor te envió aquí, tenía una razón.»\n«Está muerta», dices.\nMara cierra los ojos.\nSolo una vez.\nCuando los abre, están más duros.\n«Entonces tenía una razón y no tenía tiempo.»';

  @override
  String get sceneSixUnaFeverOutput =>
      'Una se tambalea.\nAl principio crees que solo tropezó con una piedra suelta. Luego las rodillas se le doblan.\nLa atrapas antes de que caiga al suelo. Su piel arde.\nMara avanza tan rápido que casi se le cae el arco.\n«Déjala en el suelo. Con cuidado.»\nUna intenta hablar, pero tose. El sonido es pequeño y húmedo. Demasiado viejo para una niña.\nMara le sube la manga, estudia la muñeca manchada y presiona con el pulgar bajo el labio inferior.\n«Sus labios aún no se han ennegrecido», dice. «Eso significa que todavía tenemos tiempo. No mucho.»\n«¿Puedes ayudarla?»\nMara mira hacia el molino, luego hacia el arroyo seco.\n«Puedo bajar la fiebre esta noche. El resto llevará días.»\nSeñala la parte trasera del molino.\n«Corteza de fiebre bajo la rueda vieja. Milenrama plateada junto a la compuerta rota. Tela limpia hervida en agua amarga. Si tienes el hilo de Eleanor, mantenlo cerca.»';

  @override
  String get sceneSixShowThreadOutput =>
      'Sacas el hilo.\nA Mara se le corta la respiración antes de poder ocultarlo.\n«¿Dónde conseguiste eso?»\n«Lo tenía Eleanor.»\nMara no lo toma. Solo mira.\n«Tres nudos», dice. «Uno para el cuerpo. Uno para la sangre. Uno para el nombre.»\nLa miras.\n«¿Qué nombre?»\nLos ojos de Mara se alzan hacia los tuyos.\n«El que te quitaron.»\nEl silencio después pesa más que el molino.';

  @override
  String get sceneSixAskAboutSelfOutput =>
      'Mara ríe una vez.\nNo es un sonido amable.\n«Sé lo suficiente para tener miedo.»\n«Eso no es una respuesta.»\n«No. Es la única respuesta que me mantuvo viva.»\nSe inclina hacia ti.\n«Escúchame con cuidado. Eleanor no arrastraba desconocidos por el barro de invierno. No escondía moribundos en mi molino. Y no suplicaba.»\nAlgo frío se mueve en tu pecho.\n«Suplicó por ti.»';

  @override
  String get sceneSixFragmentedMemoryOutput =>
      'Te obligas a concentrarte en la sensación.\nPor una fracción de segundo:\nSangre.\nNieve.\nUn farol.\nUna mujer gritando tu nombre.\nLuego desaparece.\nObtenido: Recuerdo fragmentado.';

  @override
  String get sceneSixWhySaveMeOutput =>
      'Mara mira hacia Una, o hacia el camino vacío donde la niña debería estar.\n«Porque algunas personas son lo bastante estúpidas para creer que un alma puede salvarse después de que el mundo ya la haya gastado.»\nLuego, más bajo:\n«Y porque sabías dónde empezó la enfermedad.»';

  @override
  String get sceneSixAskSicknessOutput =>
      'Mara señala a través de la puerta abierta. En la pared del fondo del molino, alguien ha arañado palabras en la madera.\nNO BEBAS LO QUE HA SIDO BENDECIDO.\n«El pueblo creyó que el agua de la iglesia los protegería», dice. «La gente llevaba botellas. Cuencos. Los niños la recogían con las manos.»\nRecuerdas la tela de abajo.\nNo es el pozo.\nNo es el aire.\nEmpieza donde la gente acude limpia.';

  @override
  String get sceneSixSicknessHighAwarenessOutput =>
      'Notas arañazos más recientes bajo la advertencia.\nAlguien intentó borrar un nombre.\nSolo quedan unas letras.\n«...REN»\nMara nota que miras.\nSu expresión se oscurece.\n«Eleanor llegó a la misma conclusión.»\n«¿Y luego?»\n«Luego volvió.»\n«¿A por qué?»\nMara te mira.\n«A por ti.»';

  @override
  String get sceneSixSheChoseAnotherPathOutput =>
      '«Eligió otro camino.»\nLa mandíbula de Mara se tensa.\n«Los niños no eligen caminos», dice. «Los adultos no consiguen protegerlos.»\nLas palabras golpean más fuerte de lo que deberían. Su arco baja, pero no del todo.\n«Si viniste a saber qué está cazando a la gente en estos caminos, pregunta. Pero no llames elección a lo que le ocurrió a esa niña.»';

  @override
  String get sceneSixMissingUnaGuiltUnlockedOutput =>
      'Por una vez, dejas que la culpa tenga nombre.\n«Debí quedarme con ella.»\nMara baja el arco tras un largo momento, pero su rostro no se suaviza.\n«Si aún respira, la fiebre la encontrará antes del anochecer. Recuérdalo antes de que el camino te enseñe lo fácil que es volverse práctico.»';

  @override
  String get sceneSixHelpMeHelpHerOutput =>
      '«Ayúdame y quizá aún pueda ayudarla.»\nLos ojos de Mara se afilan.\n«Ahí está. Eso sonó como alguien a quien Eleanor odiaría.»\nTe estudia y luego mira el camino vacío.\n«Pero Eleanor te ayudó de todos modos. Si Una aún respira, saber qué enfermó este lugar todavía puede importar. Pregunta lo que viniste a preguntar.»';

  @override
  String get sceneSixEnterMillOutput =>
      'Mara se detiene en el umbral y se vuelve para vigilar el camino. Entras solo.\nEl molino es más grande por dentro de lo que parecía desde fuera. Las vigas desaparecen en una sombra gris de harina. La piedra de moler está partida en el centro del suelo, rodeada por un círculo de ceniza.\nUn saco se mueve junto a la rueda vieja.\nAlgo lo rompe desde dentro y cae sobre las tablas: una rata casi del tamaño de un perro joven, sin pelo a lo largo del lomo, con los dientes amarillos mojados de pasta de grano. No huye. Este lugar la ha alimentado demasiado bien para que conozca el miedo.';

  @override
  String get sceneSixEnterMillWithUnaOutput =>
      'Mara se arrodilla junto a Una afuera y te indica que cruces la puerta.\n«Encuentra lo que necesitamos. Yo la mantendré respirando.»\nEntras solo.\nEl molino es más grande por dentro de lo que parecía desde el camino. Las vigas desaparecen en una sombra gris de harina. La piedra de moler está partida en el centro del suelo, rodeada por un círculo de ceniza.\nUn saco se mueve junto a la rueda vieja.\nAlgo lo rompe desde dentro y cae sobre las tablas: una rata casi del tamaño de un perro joven, sin pelo a lo largo del lomo, con los dientes amarillos mojados de pasta de grano. No huye. Este lugar la ha alimentado demasiado bien para que conozca el miedo.';

  @override
  String get sceneSixReenterMillOutput =>
      'Vuelves a entrar en la oscuridad cargada de harina. Mara permanece afuera. El molino no ha cambiado mientras estabas fuera, pero las tablas responden a tu peso como si te recordaran.';

  @override
  String get sceneSixKillRatWithKnifeOutput =>
      'La rata se lanza antes de que termines de sacar el cuchillo. Su peso golpea tu espinilla y sus dientes raspan el cuero. La inmovilizas contra la piedra rota y hundes la hoja una vez, luego otra.\nMuere a regañadientes. La sangre y la harina húmeda forman una pasta pálida debajo. La mordida es superficial, pero arde.';

  @override
  String get sceneSixKillRatUnarmedOutput =>
      'La rata te golpea por abajo y con rapidez. Sin una hoja, la agarras detrás del cráneo mientras sus garras te desgarran los antebrazos. Sus dientes atraviesan la manga y entran en la carne.\nLa golpeas contra la piedra de moler hasta que deja de moverse. Para entonces tienes las manos resbaladizas, los brazos abiertos y cada latido empuja fuego por la mordida.';

  @override
  String get sceneSixExitMillOutput =>
      'Retrocedes por la puerta hacia el aire frío. Mara mira la sangre sobre ti y luego la oscuridad a tu espalda. No hace preguntas. Si la rata sigue viva, la oyes moverse entre los sacos.';

  @override
  String get sceneSixAskSoundBelowOutput =>
      'El rostro de la anciana se vuelve ilegible.\n«El molino molió grano durante sesenta años», dice. «Luego el pueblo cambió lo que quería moler.»\n«¿Qué significa eso?»\n«Significa que la gente tiene hambre de más de una forma.»\nEl raspado vuelve.\nMás cerca.';

  @override
  String get sceneSixSoundHighAwarenessOutput =>
      'Comprendes que el sonido está siguiendo tu respiración.\nExactamente.\nMara nota tu expresión.\nPor primera vez, parece asustada.\nTe empuja la llave a la mano.\n«Ve. Y si la rueda empieza a girar, corre antes de entender por qué.»';

  @override
  String get sceneSixAskForestWarningOutput =>
      '«Que espera detras del molino?»\nMara escucha la pregunta como si tuviera pasos.\n«Un bosque que recuerda haber sido mas grande», dice. «Una piedra mas vieja que el camino. Una cueva pequena donde primero escondieron harina, luego personas, y al final cosas que ninguna mano honrada queria junto al fuego.»\nAprieta el hilo alrededor de su muneca.\n«Si la maleza se queda callada, no seas valiente. Estate en otra parte.»';

  @override
  String get sceneSixTakeFeverbarkOutput =>
      'La rueda vieja no se mueve cuando te colocas debajo.\nEso casi te decepciona.\nLa corteza de fiebre crece en la grieta humeda entre la rueda y la piedra, palida bajo la capa exterior y tibia donde tu cuchillo la abre. El olor es lo bastante fuerte para hacerte llorar los ojos.\nBajo las tablas, algo raspa una vez.\nNo cerca.\nNo lo bastante lejos.\nCortas solo lo que Mara pidio.';

  @override
  String get sceneSixTakeSilverYarrowOutput =>
      'La compuerta rota yace detras del molino, medio enterrada entre juncos y barro negro.\nLa milenrama plateada crece donde el agua solia dividirse. Sus hojas son finas como espinas de pez, brillantes incluso bajo la suciedad. Al arrancarla, las raices salen rojas.\nMiras hacia el cauce seco.\nPor un instante casi puedes oir agua moviendose alli.\nLuego solo es viento.';

  @override
  String get sceneSixBoilCleanClothOutput =>
      'En el cajón que describió Mara encuentras una tira de lino y una olla de hierro ennegrecida. El agua amarga se oscurece al hervir. No marrón. No negra. Algo intermedio, como un viejo moretón bajo la piel.\nMantienes la tela bajo la superficie hasta que el vapor te hace llorar. Cuando la levantas, está limpia de una forma que no parece inocente.';

  @override
  String get sceneSixPrepareRemedyOutput =>
      'Afuera, Mara machaca la corteza de fiebre con el dorso de una cuchara, desgarra la milenrama con los dedos y envuelve ambas en la tela hervida.\nBaja el paquete al agua amarga. El vapor huele a corteza, metal y lluvia atrapada en una habitación cerrada.\nUna abre los ojos cuando el cuenco llega a su boca. La ayudas a beber. Tose dos veces y luego su respiración encuentra un ritmo más lento. La fiebre retrocede.\n«El remedio funciona», dice Mara. «Aún no está completamente curada, pero lo estará. Necesito tres días para sacar el resto de la enfermedad de su sangre.»\nMara cubre los hombros de Una con una manta y te mira directamente a los ojos.\n«Yo cuidaré de ella. La curaré por completo, aunque sea lo último que haga. Tú la has traído hasta aquí. Déjame llevarla el resto del camino.»\nTe agachas junto a Una. Sus dedos encuentran tu manga una última vez.\n«¿Te vas?»\n«Tengo que hacerlo.»\nTraga saliva y asiente con más valor del que debería necesitar una niña.\n«Entonces adiós.»\n«Adiós, Una.»\nSus dedos sueltan tu manga. Mara la acerca bajo la manta. Cuando te levantas, sabes que Una no continuará el camino contigo. También sabes que ya no está sola y que dejarla aquí no significa abandonarla.';

  @override
  String get sceneSixFollowForestPathOutput =>
      'Detrás del molino encuentras el sendero que describió Mara. En cuanto la maleza húmeda se cierra a tu espalda, su voz y el molino desaparecen juntos.\nEl bosque es denso de la manera equivocada. Las ramas cuelgan demasiado bajas. Las raíces cruzan el barro como venas. Entonces los pájaros callan.\nUn oso sale de detrás de un aliso caído. Viejo, ancho, con una oreja arrancada. El barro le oscurece el hocico. Se alza lo justo para mostrarte lo que provocaría correr, luego cae a cuatro patas y bloquea el sendero.';

  @override
  String get sceneSixBackAwayFromBearOutput =>
      'Bajas la mirada y cedes el sendero al oso, un paso cuidadoso cada vez. Te sigue durante varios pasos, respirando con fuerza suficiente para mover las hojas mojadas.\nNo corres. Al final gira hacia el arroyo y el bosque vuelve a producir pequeños sonidos. Cuando rodeas el lugar, la piedra erguida espera más allá del aliso.';

  @override
  String get sceneSixDriveOffBearOutput =>
      'Sacas el cuchillo y golpeas su lomo contra la piedra erguida. El metal resuena entre los árboles.\nEl oso carga de todos modos. Aguantas hasta sentir su aliento en la cara, luego cortas la parte blanda del hocico y te arrojas a un lado. Una pata te alcanza el hombro como una rama al caer.\nEl oso ruge, más sorprendido que herido, y se pierde entre la maleza. Sigues de pie. Apenas. Más allá de las ramas rotas espera una piedra erguida.';

  @override
  String get sceneSixInspectCaveMouthOutput =>
      'Detras de la piedra erguida, las raices forman una sombra demasiado profunda para la tarde.\nTe agachas y encuentras la abertura.\nNo una cueva hecha para canciones.\nUna garganta estrecha de tierra, piedra mojada y aire frio que respira hacia fuera.\nUna tira gris de tela cuelga de una raiz. Sobre ella, dibujado con carbon desvaido: un circulo partido por una linea.\nLa misma forma. O lo bastante parecida para que se te cierre el estomago.\nTe llevas la tela porque dejarla parece mas peligroso.';

  @override
  String get sceneSixEnterCaveOutput =>
      'La cueva te raspa los hombros al entrar.\nDentro hay espacio suficiente para doblarte, no para olvidar el peso de la tierra sobre tu cabeza. El hollin mancha una pared. Alguien encendio fuego aqui una vez, no por calor. Para esperar.\nEn el rincon hay un cofre de madera hinchada. Los bordes de metal se han puesto verdes. La tapa lleva la misma marca del circulo y la linea.\nTe duele la cabeza antes de recordar que la reconoces.';

  @override
  String get sceneSixOpenCaveCacheCleanOutput =>
      'El alambre encuentra la cerradura vieja como si ya hubiera estado aqui.\nEl clic es pequeno.\nEn la cueva suena definitivo.\nDentro no hay tesoro. Solo cosas dejadas para un dia sin mejores opciones: una espada corta y oxidada, una armadura fea de cuero y hierro, y una moneda sin rostro de rey.\nSolo el circulo dividido.\nCuando la tomas, el frio permanece demasiado tiempo en tu palma.';

  @override
  String get sceneSixOpenCaveCacheForcedOutput =>
      'La cerradura te rechaza, asi que haces que la madera responda en su lugar.\nSe parte con suficiente ruido para que la cueva contenga el aliento.\nDentro no hay tesoro. Solo cosas dejadas para un dia sin mejores opciones: una espada corta y oxidada, una armadura fea de cuero y hierro, y una moneda sin rostro de rey.\nSolo el circulo dividido.\nPuede que hayas roto el cofre. No rompiste lo que esperaba dentro.';

  @override
  String get sceneSixLeaveForValleyOutput =>
      'Más allá de la cueva, el sendero del bosque se aleja del molino y se une al camino que desciende hacia el Valle. Los árboles se abren. Las huellas de carros reaparecen bajo tus botas. Delante, donde el camino vuelve a recordar a la gente, las luces de una taberna esperan en el crepúsculo.';

  @override
  String get sceneSevenTitle => 'Escena 7 - La taberna del camino';

  @override
  String get sceneSevenBody =>
      'La taberna espera donde el camino del molino empieza a recordar a la gente.\nNo es grande. Techo bajo, vigas manchadas de humo, postigos hinchados por la lluvia. Fuera, dos carros se inclinan en el barro. Dentro, el calor te alcanza antes que la bienvenida.\nNadie deja de hablar cuando entras.\nEso casi alivia.\nJunto a la barra, tres hombres con abrigos sucios del camino tienen a la tabernera atrapada entre la risa y el trabajo. Uno mueve sus vasos justo fuera de su alcance. Otro lanza monedas de cobre al ale derramado y le dice que se arrodille si quiere cobrar. El tercero vigila la sala y solo sonrie cuando alguien mira a otro lado.\nEl rostro de la tabernera esta tranquilo como un puno cerrado.\nDetras del hogar, una mujer con chal rojo se sienta sola. Ojos pintados. Manos cansadas. Vigila la puerta con mas fuerza que nadie te vigila a ti.';

  @override
  String get sceneSevenChoiceDefendTavernkeeper => 'Defender a la tabernera';

  @override
  String get sceneSevenChoiceStayNeutral => 'No meterte y observar';

  @override
  String get sceneSevenChoiceJoinBullies => 'Unirte a los hombres de la barra';

  @override
  String get sceneSevenChoiceSpeakWithJana =>
      'Hablar con la mujer del chal rojo';

  @override
  String get sceneSevenChoiceAcceptChildQuest => '«La encontrare.»';

  @override
  String get sceneSevenChoiceAskReward => '«Cuanto pagas?»';

  @override
  String get sceneSevenChoiceRefuseChildQuest => '«No puedo ayudarte.»';

  @override
  String get sceneSevenChoiceSearchTavernYard =>
      'Registrar el patio de la taberna';

  @override
  String get sceneSevenChoiceAskBulliesAboutChild =>
      'Preguntar a los hombres por la nina perdida';

  @override
  String get sceneSevenChoiceConfrontBullies =>
      'Enfrentarte a los hombres en el cobertizo';

  @override
  String get sceneSevenChoiceRescueChild => 'Sacar a la nina';

  @override
  String get sceneSevenChoiceBetrayBullies =>
      'Traicionar a los hombres y llevarte a la nina';

  @override
  String get sceneSevenChoiceStayWithBullies =>
      'Mantener tu lugar con los hombres';

  @override
  String get sceneSevenChoiceReturnChildRefuseReward =>
      'Devolver a la nina y rechazar el pago';

  @override
  String get sceneSevenChoiceReturnChildTakeReward =>
      'Devolver a la nina y tomar la moneda';

  @override
  String get sceneSevenChoiceDemandSexualPayment => 'Exigir mas que moneda';

  @override
  String get sceneSevenChoiceBringMilaToJana =>
      'Llevar a Mila de vuelta con Jana';

  @override
  String get sceneSevenChoiceSellMilaAfterRescue =>
      'Vender a Mila de vuelta a Mali Radojica';

  @override
  String get sceneSevenChoiceKillMila => 'Asegurarte de que Mila no hable';

  @override
  String get sceneSevenDefendTavernkeeperOutput =>
      'Te colocas entre los hombres y la barra antes de decidir si es sensato.\nLa sala se estrecha alrededor del movimiento.\n«Pagadle», dices.\nEl hombre de las monedas te mira de arriba abajo. Ve el camino en ti. Tal vez el molino. Tal vez algo peor.\nSu sonrisa falla primero.\nLa tabernera no te da las gracias. Todavia no. Solo toma las monedas mientras los hombres fingen que iban a irse de todos modos.\nAl pasar, uno te roza el hombro.\n«El camino es estrecho fuera», murmura.\nUna promesa. O una invitacion.';

  @override
  String get sceneSevenStayNeutralOutput =>
      'Dejas que la sala conserve su forma.\nLos hombres rien. La tabernera se agacha, recoge las monedas del suelo mojado y se endereza sin mirar a nadie.\nNo es valentia.\nEs practica.\nDesde el hogar, la mujer del chal rojo te mira mirar. Su expresion dice que aprendio el precio de los hombres neutrales.';

  @override
  String get sceneSevenJoinBulliesOutput =>
      'Te ries con ellos.\nSale mas facil de lo que deberia.\nEl hombre de las monedas te hace sitio en la barra. Los ojos de la tabernera suben a los tuyos y luego bajan. No miedo. Medicion.\n«Nuevo amigo del camino», dice uno. «Bebe con nosotros, entonces. Nos gusta la gente que entiende como funciona una sala.»\nDetras del hogar, la mujer del chal rojo se queda completamente inmovil.';

  @override
  String get sceneSevenSpeakWithJanaOutput =>
      'La mujer del chal rojo te deja acercarte, pero su mano queda cerca del pequeno cuchillo oculto bajo la mesa.\n«Me llamo Jana», dice. «Si quieres calor, paga a la tabernera. Si quieres mentiras, pregunta a los hombres de la barra. Si me quieres a mi, vuelve cuando mi hija este en casa.»\nLas ultimas palabras casi se rompen.\nCasi.\n«Se llama Mila. Siete anos. Pelo castano. Le falta un diente delantero. Jugaba detras del establo antes del anochecer. Luego desaparecio.»\nJana pone tres piezas de plata sobre la mesa.\n«Es lo que tengo. Encuentrala si aun puede ser encontrada.»';

  @override
  String get sceneSevenAcceptChildQuestOutput =>
      '«La encontrare.»\nJana te mira como si la bondad fuera otra trampa.\nLuego cierra los dedos sobre la plata y la retira.\n«Traemela respirando», dice. «Discutiremos la deuda despues.»';

  @override
  String get sceneSevenAskRewardOutput =>
      '«Cuanto pagas?»\nLa boca de Jana se tensa, pero empuja otra vez las tres piezas de plata.\n«Todo lo que tengo que se pueda gastar. Tengo otras cosas que los hombres creen poder poner precio. No me hagas nombrarlas.»\nLa verguenza en su voz no es suya. Pertenece a todos los que le ensenaron a esperar la pregunta.';

  @override
  String get sceneSevenRefuseChildQuestOutput =>
      '«No puedo ayudarte.»\nJana asiente una vez, como si no esperara otra cosa y se odiara por haber preguntado.\n«Entonces no pongas cara triste», dice. «Las caras tristes son para quienes quieren credito sin cargar peso.»';

  @override
  String get sceneSevenSearchTavernYardOutput =>
      'El patio trasero de la taberna es barro, paja y viejas huellas de ruedas.\nJunto a la puerta del establo encuentras una pisada infantil medio llena de lluvia. Al lado: ceniza de tabaco barato y una cinta azul enganchada en un clavo.\nUn cobertizo bajo se agacha mas alla de los carros, donde guardan el carbon seco.\nDesde dentro llega un sonido pequeno.\nNo un llanto.\nEl esfuerzo de no llorar.';

  @override
  String get sceneSevenAskBulliesAboutChildOutput =>
      'Bebes con los hombres hasta que su cautela se afloja.\nUno se queja de la nina antes de recordar que no deberia existir.\n«La pequena rata vio las botellas marcadas», murmura. «Vio que carro se las llevo. Mali Radojica dice que los compradores del camino pagan mas por una nina callada que por una testigo muerta.»\nLos otros se quedan en silencio.\nLuego te miran.\nEsperando ver que clase de persona han invitado.';

  @override
  String get sceneSevenConfrontBulliesOutput =>
      'El cobertizo huele a sacos humedos y humo viejo.\nMila esta dentro, atada con una cuerda demasiado grande para sus munecas. Sus ojos te encuentran primero. No grita. Nina lista.\nLos hombres bloquean la puerta detras de ti.\n«No es tuya», dice uno.\nOtro golpea con la bota el lado de una caja. La madera lleva una marca tenue de iglesia.\nAhora el motivo queda claro: la nina vio su comercio. Agua bendita, botellas robadas, nombres arrastrados por el barro. Una testigo lo bastante pequena para vender y lo bastante pobre para desaparecer.';

  @override
  String get sceneSevenRescueChildOutput =>
      'Te mueves antes de que terminen de decidir quien golpea primero.\nNo es limpio. Un taburete se rompe. Un diente golpea la pared. Mila se arrastra bajo los sacos cuando se lo ordenas, y cuando el ultimo hombre cae de rodillas te pones entre el y la nina.\n«Corre al hogar», le dices.\nEsta vez corre.';

  @override
  String get sceneSevenBetrayBulliesOutput =>
      'Sonries como si siguieras siendo uno de ellos.\nLuego cortas la cuerda de Mila.\nDurante un aliento nadie entiende la sala.\nEso basta.\nEl hombre mas cercano te alcanza; usas su propia copa contra su boca. El segundo resbala en el polvo de carbon. El tercero decide que la lealtad sirve menos que respirar y huye por la puerta lateral.\nMila te mira, temblando.\n«Tu tambien eres malo?» pregunta.\nNo tienes una respuesta limpia.\n«Esta noche no», dices.';

  @override
  String get sceneSevenStayWithBulliesOutput =>
      'No te mueves hacia la cuerda.\nLa nina lo entiende antes que los hombres.\nEso es lo peor.\nUno te palmea el hombro.\n«Sabia que tenias juicio.»\nFuera, la taberna sigue hablando. Dentro, Mila deja de mirarte.\nAlgo en ti se vuelve mas facil de cargar porque se ha vuelto mas pequeno.';

  @override
  String get sceneSevenReturnChildRefuseRewardOutput =>
      'Jana ve a Mila antes de que la nina llegue a la sala.\nEl sonido que hace no es una palabra.\nMila choca contra ella, y Jana se cierra alrededor de la nina con tanta fuerza que parece doloroso.\nCuando la plata aparece en la mano temblorosa de Jana, cierras sus dedos sobre ella.\n«Quedatela.»\nElla alza la vista, sospechando incluso de la misericordia.\n«Entonces que quieres?»\nPor una vez, la respuesta no te cuesta nada.\n«Que duerma en algun sitio con una puerta que cierre.»';

  @override
  String get sceneSevenReturnChildTakeRewardOutput =>
      'Jana sostiene a Mila con un brazo y te paga con el otro.\nTres piezas de plata. Calientes por su palma.\n«Dije que pagaria», dice.\nLas tomas porque las promesas son una de las pocas monedas que este lugar aun entiende.\nMila mira como las monedas desaparecen en tu mano y no dice nada.';

  @override
  String get sceneSevenBringMilaToJanaOutput =>
      'Mila mantiene una mano en tu manga durante todo el camino de regreso a la taberna. En el umbral se detiene, no porque quiera huir, sino porque la esperanza se ha convertido en otra cosa que puede doler.\nAl otro lado de la sala, Jana se levanta antes de que nadie diga su nombre.\nTodavia hay tiempo para decidir que clase de deuda sera esto.';

  @override
  String get sceneSevenBringMilaToHideoutOutput =>
      'No llevas a Mila por la sala principal.\n«Dile a tu madre que el comprador llego temprano», susurras. «Dile que Mali Radojica buscara primero en la taberna. Tiene que huir ahora.»\nMila entiende la forma del peligro demasiado rapido para una nina.\nJana te espera detras del establo con un fardo ya atado bajo el chal. No gasta aire preguntando si la mentira aguantara.\n«Por aqui.»\nSu escondite es un sotano bajo un cobertizo de toneles quemado, tan bajo que todos deben arrodillarse para entrar. Solo alli, con Mila envuelta en una manta y la trampilla cerrada sobre vosotros, Jana deja la plata sobre una caja volcada.\n«Primero la deuda», dice. «Luego decidimos si la manana puede encontrarnos.»';

  @override
  String get sceneSevenSellMilaAfterRescueOutput =>
      'No llevas a Mila por la sala principal.\nMali Radojica espera junto a la puerta lateral como si supiera que todos los caminos dentro de ti acabarian doblandose hacia un precio.\n«Cambiaste de idea?», pregunta.\n«Cambie el precio.»\nEl dinero que te da pesa mas que la plata de Jana y esta mas frio que la lluvia. Mila lo entiende antes de que nadie se lo explique. Esa es la parte que te seguira.\nMas tarde, Jana pregunta si encontraste algo.\nLe dices que el patio estaba vacio, las huellas lavadas, la noche demasiado llena de mentiras.\nCree la ultima parte.';

  @override
  String get sceneSevenKillMilaOutput =>
      'Llevas a Mila lejos de la luz.\nHay elecciones que el mundo no puede malinterpretar, aunque nadie las vea ocurrir. Esta es una de ellas.\nCuando vuelves, tus manos estan lo bastante limpias para una sala que no quiere saber cosas.\nJana se planta ante ti antes de que llegues al hogar.\n«La encontraste?»\nDejas que el silencio haga parte del trabajo, luego niegas con la cabeza.\n«No.»\nDurante los proximos dos caminos, cada rumor sobre una nina desaparecida encontrara tu rostro antes que tu nombre.';

  @override
  String get sceneSevenDemandSexualPaymentOutput =>
      'Dejas la plata entre vosotros.\n«Más que dinero», dices.\nJana se queda inmóvil.\nNo está sorprendida. Eso es peor.\nPor un momento ves cuánto puede cansarse una persona antes de dejar de llamar a cada insulto por su nombre.\n«Cuando ella se duerma», dice Jana.\nNo hay ternura en ello. No hay deseo. Solo cálculo y una puerta que se cierra en algún lugar dentro de ella.\nMás tarde, cuando la habitación está oscura y todo termina sin ternura, ves la marca en lo alto de su muslo: un círculo atravesado por una línea fina.\nSe te revuelve el estómago.\nUn fragmento de memoria se abre.\nUn chal rojo en el suelo. Una voz de mujer que dice: «No respondas cuando susurre.»\nTu mano, más joven o quizá solo más limpia, dibuja el mismo círculo dividido en la ceniza.\nEntonces el recuerdo se cierra.\nJana no pregunta qué has visto.\nYa ha pagado demasiado.';

  @override
  String get chapterSelectTitle => 'Selección de Capítulos';

  @override
  String get backToMenuButton => 'Volver al Menú';

  @override
  String get chapterMpCh1Title => '¿Quién soy yo?';

  @override
  String get chapterFpCh1Title => 'Jaula de oro';

  @override
  String get tutorialTitle => 'Tutorial de Mecánicas de la Princesa';

  @override
  String get tutorialDialogContent =>
      '¿Te gustaría ver un breve tutorial para entender la mente radical de la princesa Valeria y las mecánicas de la corte?';

  @override
  String get no => 'NO';

  @override
  String get yes => 'SÍ';

  @override
  String get captainOfTheGuard => 'Capitán de la Guardia';

  @override
  String get captainValeriaComment =>
      'Este es el Capitán de la Guardia. Un hombre severo, completamente ligado al deber y la costumbre... sin embargo, hay algo en la forma rígida en que mantiene su postura que admiro secretamente. Debo tener cuidado de no mostrarlo.';

  @override
  String get tutorialStep0 =>
      'Bienvenido. Soy la princesa Valeria. Si vas a ayudarme a navegar por las traicioneras aguas de esta corte y completar mi campaña, primero debes entender las reglas bajo las que me veo obligada a jugar.';

  @override
  String get tutorialStep1 =>
      'En mi mundo, cada elección que tomas resuena en las sombras. Cada decisión trae consecuencias: algunas serán claras y visibles a tus ojos, mientras que otras permanecerán completamente ocultas, moviendo piezas en el tablero sin tu conocimiento.';

  @override
  String get tutorialStep2 =>
      'Mira mis atributos principales. El primero es la Postura (POI), mi máscara pública y compostura cortesana. Protégela con tu vida. Si mi POI cae demasiado, mi máscara se romperá, la corte expondrá mi traición y será un Game Over absoluto, obligándote a cargar tu última partida.';

  @override
  String get tutorialStep3 =>
      'Luego tenemos la Individualidad (IND), la medida de mi libre albedrío, y la Astucia (CUN), mi arma más afilada para el engaño estratégico. Mantener IND y CUN altos es vital, ya que una puntuación alta en estos atributos desbloqueará opciones únicas y escenas ocultas que de otro modo permanecerían cerradas para ti.';

  @override
  String get tutorialStep4 =>
      'Pero recuerda la amenaza invisible: la Sospecha (SIG). Es la métrica silenciosa de desconfianza de la corte. A medida que la SIG aumenta, la nobleza susurra, los guardias vigilan más de cerca y ciertas oportunidades desaparecerán de tu alcance. No dejes que miren detrás de mi máscara.';

  @override
  String get tutorialStep5 =>
      'No puedo romper estas cadenas sola. Para encender las chispas de un nuevo amanecer y derribar este régimen viejo y decadente, debo interactuar con varios personajes clave. Para obtener su alianza, su Lealtad debe superar un cierto umbral; de lo contrario, se negarán a estar a mi lado cuando llegue la hora final de nuestra rebelión.';

  @override
  String get tutorialStep6 =>
      'Sin embargo, debes tener un cuidado extremo. Susurrar mis ideas radicales en público o en lugares imprudentes expondrá a quienes escuchen, alterando directamente el destino de estas personas y poniendo sus vidas en grave peligro.';

  @override
  String get tutorialStep7 =>
      'Toma al Capitán de la Guardia, por ejemplo. Un hombre severo, ligado al deber. Al exponer la corrupción de la corte, su lealtad acaba de pasar del 15% al 45%. Examinemos este cambio juntos.';

  @override
  String get tutorialStep8 =>
      'Mira ahora la esquina superior derecha de tu pantalla. Sigue la flecha naranja y toca el icono del Diario para inspeccionar mis estadísticas actuales y presenciar su progreso. Haz clic en cualquier atributo del diario para obtener más información.';

  @override
  String get princessValeria => 'Princesa Valeria';

  @override
  String get openJournalTooltip => 'Abrir diario';

  @override
  String get continueButton => 'CONTINUAR';

  @override
  String get finishTutorialButton => 'TERMINAR TUTORIAL';

  @override
  String get tapJournalToContinue => 'TOCA EL DIARIO PARA CONTINUAR';

  @override
  String get backButton => 'ATRÁS';

  @override
  String get openHere => 'ABRIR AQUÍ';

  @override
  String get closeButton => 'CERRAR';

  @override
  String get valeriasJournalTitle => 'Diario de Valeria';

  @override
  String get coreStatsTitle => 'Atributos Principales (Toca para inspeccionar)';

  @override
  String get courtRelationshipsTitle => 'Relaciones de la Corte y Sombras';

  @override
  String get captainTitle => 'Capitán de la Guardia';

  @override
  String get captainFaction => 'Facción: Realistas (Dudoso)';

  @override
  String get captainLoyaltyLabel => 'Capitán de la Guardia (Lealtad)';

  @override
  String get attributeSubtitle => 'Atributo';

  @override
  String get statPoiName => 'Postura';

  @override
  String get statPoiDesc => 'Tu máscara pública y compostura cortesana.';

  @override
  String get statIndName => 'Individualidad';

  @override
  String get statIndDesc =>
      'La medida de tu libre albedrío e identidad personal.';

  @override
  String get statCunName => 'Astucia';

  @override
  String get statCunDesc =>
      'Tu arma más afilada para el engaño estratégico. Esencial para la manipulación.';

  @override
  String get statSigName => 'Sospecha';

  @override
  String get statSigDesc => 'La métrica de desconfianza de la corte.';

  @override
  String get unknownCharacterDesc => 'Aún no he contactado a esta persona.';

  @override
  String get prologueTitle => 'Prólogo';

  @override
  String get prologueNarrative =>
      'Veintidós años. Ese je el tiempo que he vivido dentro de la rígida estructura que construyeron mis antepasados, un sistema ahora gobernado por mi padre, el rey Roderick.\nPara mi hermano, Baldric, este reino es un derecho de nacimiento que debe heredar y proteger. Para mi padre, es un tablero de ajedrez. Y hoy, descubrí exactamente qué casilla debo ocupar.\nUn matrimonio táctico. Una alianza sellada con mi sangre y delimitada por un anillo, diseñada para pacificar a los señores del norte.\n\nPiensan que mi educación fue una herramienta para convertirme en un adorno ingenioso para la mesa de algún señor. No se dan cuenta de que saber cómo funciona el mecanismo solo te hace comprender con qué facilidad se može aplastar.\nTodavía recuerdo las palabras de Lord Theron, el hermano de mi abuelo, antes de que las sombras se lo llevaran cuando yo tenía dieciséis años. A diferencia del resto de mi familia, él creía que las personas debían elegir sus propios caminos, no dejar que los eligieran reyes, sacerdotes y tradiciones ancestrales.\n\n\"Nada es verdaderamente real, Valeria. Quieren que llevemos nuestras cadenas con orgullo. Que no cuestionemos. Que no pensemos. Solo que obedezcamos, vivamos y muramos por su visión de la paz.\nNo te inclines ante nadie, Valeria. Forja tu propio camino y deja que los demás forjen el suyo\".\n\nLa corte lo llamaba loco. Mi padre lo llamaba una amenaza. Yo lo llamaba el único hombre que se atrevía a decir la verdad.';

  @override
  String get prologueChoiceBegin => 'Comenzar el viaje';

  @override
  String get charCaptainName => 'Capitán de la Guardia';

  @override
  String get charCaptainDesc =>
      'Un joven capitán de origen humilde que se ganó su puesto por mérito propio y no por sangre. Honesto, capaz y frustrantemente difícil de comprender, es una de las pocas personas en la corte que nunca parece impresionada por la realeza.';

  @override
  String get charBlacksmithName => 'Hijo del Herrero';

  @override
  String get charBlacksmithDesc =>
      'Un revolucionario escondido a la vista de todos en las forjas de la ciudad. Su martillo golpea por un tipo diferente de justicia.';

  @override
  String get charDoctorName => 'Médico Real';

  @override
  String get charDoctorDesc =>
      'El médico personal del Emperador. Bajo sus elixires curativos se esconde un laboratorio alquímico dedicado a una causa mayor.';

  @override
  String get menuSupportDevs => 'Apoya a los Desarrolladores';

  @override
  String get menuSupportDesc =>
      '¡Hola! \n\nSomos dos desarrolladores aficionados que invierten su tiempo libre en el desarrollo de Scripta. El juego es completamente gratuito, pero si deseas apoyarnos y ayudarnos a pagar los servidores (o al menos el café mientras programamos hasta tarde en la noche), puedes hacerlo viendo un breve anuncio.\n\n¡Tu apoyo significa el mundo para nosotros!';

  @override
  String get menuSupportTitle => '¡Apóyanos!';

  @override
  String get menuSupportLater => 'Quizás más tarde';

  @override
  String get menuSupportWatchAd => 'Ver anuncio';

  @override
  String get menuSupportLoading => 'Cargando anuncio...';

  @override
  String get sceneSixSecondBearEncounterOutput =>
      'Regresas de la cueva con el hierro de otra persona encima y el cartel de otra persona en el bolsillo.\n\nEl bosque te permite avanzar diez pasos.\n\nLuego se detiene.\n\nLos pájaros callaron en el mismo orden que la primera vez. Primero los lejanos. Luego los más cercanos. Luego las hojas, como si ellas también supieran que no deben moverse.\n\nEl oso sale del carrizo sin prisa.\n\nViejo, ancho, sin una oreja. El barro de su hocico se secó formando una máscara oscura. Su mirada no es de enojo. Eso es peor. Te mira como algo que debería haber entendido el límite una vez antes.\n\nEsta vez no hay nada que se interponga entre tú y la cueva.\n\nSe interpone entre usted y el regreso.';

  @override
  String get sceneSixChoiceKillBear => 'Intenta matar al oso';

  @override
  String get sceneSixKillBearSuccessOutput =>
      'No crees que eres más fuerte que él.\n\nEso sería la muerte.\n\nSimplemente piensas que algún día estarás menos roto de lo que deberías.\n\nLa poción todavía mantiene al mundo en paz. Un vendaje mantiene la cadera cerrada. La armadura de la cueva apesta a sangre vieja y húmeda, pero recibe el primer golpe en lugar de tu piel. La espada corta en la mano derecha no es bonita. El cuchillo de la izquierda no es justo. Nada aquí exige honestidad.\n\nEl oso corre.\n\nNo lo recibes como a un guerrero. Le recibes como a un hombre que ya ha aprendido que las puertas no se rompen cuando son más difíciles.\n\nEl primer golpe te pone de rodillas. La armadura está abollada. Por un momento, tus costillas olvidan cómo se extienden. Pero no te quiebras.\n\nCuando se eleva por encima de ti, ves la vieja herida debajo del cuello, el lugar donde el cabello ya no crece. Allí no se golpea fuerte.\n\nLe diste justo ahí.\n\nLa espada se queda corta, demasiado superficial. El cuchillo acaba lo que la espada no pudo.\n\nEl oso rugió de modo que el bosque se convirtió sólo en ese sonido por un momento. Una pata pasa por tu cara y corta la roca detrás de ti. No te lo pierdas por completo la segunda vez. La sangre llenó tu boca.\n\nPero tú te quedas dentro, debajo de él, donde su poder no tiene cabida.\n\nCuando colapsa, la tierra se mueve.\n\nTe acuestas junto a él durante mucho tiempo.\n\nNo porque hayas ganado.\n\nSino porque el cuerpo está tratando de decidir si podrá sobrevivir a la victoria.\n\nCuando finalmente te levantas, el bosque vuelve a respirar.';

  @override
  String get sceneSixKillBearFailInjuredOutput =>
      'Actúas como si el coraje fuera lo mismo que la fuerza.\n\nEl oso te enseña la diferencia antes de llegar al segundo paso.\n\nEl primer disparo no parece rápido. Simplemente sucede de repente. La armadura, si la tienes, no llega a convertirse en un muro. Un cuchillo, si lo sostienes, no se convierte en una amenaza. El cuerpo, que ya estaba perdiendo sangre, ya se estaba rompiendo, ya estaba siendo reparado a la fuerza, finalmente encontró algo que no negocia.\n\nVuelas entre arbustos mojados y golpeas una raíz. El mundo está fuera de tus pulmones.\n\nEl oso no tiene por qué comerte.\n\nEs suficiente con dejarte así.\n\nSe le oye alejarse, pesado e indiferente. Sólo entonces te das cuenta de que todavía estás respirando.\n\nEso no es misericordia.\n\nEso es un insulto.';

  @override
  String get sceneSixKillBearDeathOutput =>
      'La decisión dura más que la pelea.\n\nEl oso te alcanza como un árbol que cae.\n\nHay un momento en el que todavía crees que encontrarás un ángulo, una debilidad, un milagro. Entonces una pata abre tu hombro y todos esos pensamientos pasan a ser de otra persona.\n\nUna piedra.\n\nHojas.\n\nSangre caliente en barro frío.\n\nLo último que oyes no es un rugido.\n\nSólo un bosque que continúa sin ti.';

  @override
  String get sceneSixUseArmorAsBaitOutput =>
      'Sacas la fea armadura de la cueva lentamente, sin movimientos bruscos.\n\nCada cinturón que sueltas suena demasiado fuerte.\n\nLo arrojas a un lado, entre los juncos, donde el barro aún conserva restos de grasa animal y humo antiguo de la cueva. El metal choca contra la piedra. La cabeza del oso se volvió.\n\nNo porque lo haya engañado.\n\nSino porque le dio una razón para no elegirte ahora mismo.\n\nTe retiras mientras hueles el hierro de otra persona, la sangre de otra persona, la marca de otra persona. Cuando corres, sólo corres cuando sabes que el bosque puede volver a oírte.';

  @override
  String get sceneSevenBandAmbushOutput =>
      'No te llaman.\n\nSería más justo de lo que te mereces.\n\nTe das cuenta de que el pub detrás de ti se ha calmado junto a una mesa. La puerta se cierra. El barro detrás del edificio ahoga el sonido de los pasos hasta que son tres.\n\nMali Radojica está parado frente a ti. Repollo a la izquierda. Radan a la derecha, lo suficientemente cerca como para no tener que correr.\n\n\"El camino es estrecho\", dice Mali Radojica. \"¿Recuerdas? Te lo dije.\"\n\nKele sonrió y mostró su palma.\n\n\"Dale un sonajero. Luego hablaremos de lo valiente que eres\".';

  @override
  String get sceneSevenTalkDownBandOutput =>
      '«Si solo quisierais mi bolsa, Kele ya la habria levantado mientras bebia. Me trajisteis fuera porque quereis saber que se.»\n\nLos ojos de Mali Radojica se estrechan.\n\nSigues hablando antes de que Kele pueda disfrutar del silencio.\n\n«Una nina desaparecida. Botellas marcadas. Un muerto cuyo cuchillo camina en mi cinturon. Robadme y no aprendeis nada. Dejadme caminar y quiza sea util.»\n\nRadan cambia el peso. Kele mira a Mali Radojica pidiendo permiso para ser estupido.\n\nMali Radojica no se lo da.\n\n«Otra pregunta sobre la nina», dice, «y la utilidad termina.»\n\nTe dejan pasar porque no los asustaste. Te volviste, por un momento, mas valioso entero.';

  @override
  String get sceneSevenLetBandSearchYouOutput =>
      'Levantas las manos.\n\nKele lo disfruta más de lo que debería. Sus dedos recorren tus bolsillos, tu cinturón, tu camisa. Toma el dinero si lo tiene. Tocó la extraña llave e inmediatamente la soltó, como si la hubiera mordido un metal.\n\n\"¿Qué es esto?\"\n\n\"No lo sabes\", dice Mali Radojica en voz baja.\n\nKele lo escucha. Recuerdas eso.\n\nLuego encuentra un cuchillo.\n\nSu sonrisa desaparece.\n\nNo lentamente.\n\nDe repente.\n\n\"Mali Radojica.\"\n\nMali Radojica lo tomó de su mano. Lo giró hacia la luz que entraba por la ventana trasera de la posada. Pasó el pulgar por el rasguño del mango: tres muescas y luego una menos profunda debajo de ellas.\n\n\"¿Dónde encontraste esto?\" pregunta.\n\nRadan dio un paso más hacia él.\n\nKele ya no parece un hombre que quiera robarte.\n\nParece un hombre que acaba de encontrar una tumba.';

  @override
  String get sceneSevenKnifeTruthOutput =>
      '\"Lo encontré con un hombre muerto\".\n\nKele te golpea antes de que Mali Radojica pueda levantar la mano.\n\nNo lo suficientemente fuerte como para derribarte. Lo suficiente como para llenar tu boca con el sabor del hierro.\n\n\"El nombre\", dice Mali Radojica.\n\nNo lo conoces.\n\nY esa es la peor respuesta posible.\n\nSi tienes medio anillo, sácalo lentamente.\n\n\"Él tenía esto\".\n\nEl rostro de Mali Radojica no cambió, pero sus dedos se apretaron alrededor del cuchillo.\n\n\"METRO.\"\n\nKale escupe en el barro.\n\n\"Milicia.\"\n\nAsí fue como el nombre adquirió cuerpo por primera vez.';

  @override
  String get sceneSevenShowLetterToBandOutput =>
      'Sacas la carta.\n\n\"Esto fue en su casa.\"\n\nKele extiende la mano, pero Mali Radojica se lo arranca antes de arrugarlo. Lee lentamente. Sus labios se mueven ante palabras que no son para gente de la carretera.\n\nNo vengas si estuvieras bien.\n\n\"Tonto\", dice Kele. Su voz se quiebra a mitad de camino. \"Le dije que no fuera tras ella\".\n\nMali Radojica dobló la carta con más cuidado de lo que esperaba.\n\n\"Si lo mataste, morirás esta noche\".\n\n\"Si lo hubiera matado, no te habría dado esto\".\n\nEso no es prueba.\n\nPero la duda es lo suficientemente fuerte como para guardar el cuchillo.';

  @override
  String get sceneSevenLieBoughtKnifeOutput =>
      '\"Lo compré\".\n\nKele se rió.\n\n\"¿De quién?\"\n\nDebería haber un nombre allí.\n\nNo existe.\n\nMali Radojica te observa sin pestañear.\n\n\"Miliša no vendía cuchillos. Vendía llaves de otras personas, historias falsas y a sí mismo cuando se aburría. Nunca un cuchillo.\"\n\nUna mentira permanece entre ustedes como aceite derramado.\n\nUna chispa será suficiente.';

  @override
  String get sceneSevenClaimKilledFriendOutput =>
      '\"Yo lo maté\".\n\nEsa no es la respuesta.\n\nEs una piedra arrojada a un pozo.\n\nKele va primero. Mali Radojica no lo detuvo. Radan cerró el espacio. Tres no atacan como guardia. No hay ningún deber en ellos. Sólo un hábito.\n\nSi querías ver si te tenían miedo, obtuviste una respuesta.\n\nNo es suficiente.';

  @override
  String get sceneSevenShowStrangeKeyToBandOutput =>
      'No sacas el cuchillo.\n\nSacas la llave oscura.\n\nParece una tontería por un momento. La clave no es un arma.\n\nEntonces Mali Radojica ve una señal.\n\nNo lo reconoce como un hombre que sabe. Lo reconoce como un perro que detecta una vieja trampa debajo de las hojas.\n\n\"Guárdalo\", dice.\n\nKele se rió y luego se detuvo cuando vio el rostro de Mali Radojica.\n\n\"¿Qué es?\"\n\nMali Radojica no le responde.\n\nÉl te dice:\n\n\"Algunas deudas no se pagan a las personas que usan esas cosas\".';

  @override
  String get sceneSevenBandKillsYouOutput =>
      'Intentas encontrar una frase que te mantenga con vida.\n\nSólo encuentras aire.\n\nMali Radojica suspiró, casi decepcionado.\n\n\"Verás\", dice Keleu, \"por eso primero preguntas y luego cortas. A veces la gente realmente no tiene nada útil\".\n\nRadan te agarra del hombro.\n\nNo puedes ver el cuchillo.\n\nSimplemente sientes que el mundo se reduce repentinamente a un lugar cálido debajo de tus costillas.\n\nLa posada está cerca. La luz está cerca.\n\nNadie sale.';

  @override
  String get sceneSevenStealBandBobbyPinOutput =>
      'Kele habla con las manos.\n\nÉsa es su debilidad.\n\nCada vez que sonríe, su abrigo se abre lo suficiente como para ver la costura interior. Allí, en una estrecha tira de cuero, hay una fina pieza de metal doblada en un ángulo familiar.\n\nNo es igual al tuyo.\n\nMejor.\n\nEsperas a que arroje una moneda sobre el mostrador. Todos miran hacia donde cae.\n\nTu mano va donde nadie mira.\n\nEl paquete se sale de la cinta como un hueso de pescado hervido.\n\nKele continuó riendo durante tres respiraciones más.\n\nLuego se detiene.\n\nNo sabe por qué.\n\nSabes.';

  @override
  String get sceneSevenWinBobbyPinGamblingOutput =>
      'Kele no tiene suficiente plata para pagar la apuesta.\n\nEntonces tira algo más.\n\nUna mochila delgada, rayada en la parte superior, envuelta en una tira de cuero sucia.\n\n\"Vale más que el dinero si estás encerrado donde no deberías estar\", afirma.\n\nMali Radojica lo miró como si lo odiara por decir eso en voz alta.\n\nTu tiras.\n\nLos dados se detienen.\n\nEsta vez la habitación no te engaña.';

  @override
  String get sceneSevenAskJanaLastSeenOutput =>
      '\"¿Cuándo fue la última vez que la viste?\"\n\nJana respondió de inmediato. Demasiado rápido. Es como si se repitiera esa frase para que no se rompiera.\n\n\"Detrás del granero. Hacia el anochecer. Llevaba una cinta azul en el pelo porque decía que así la hacía menos visible para la gente que miraba hacia abajo\".\n\n\"¿Qué gente?\"\n\nJana miró hacia la barra.\n\n\"Los niños dan nombres extraños a lo que temen.\"';

  @override
  String get sceneSevenAskJanaHiddenTruthOutput =>
      '\"¿Qué no me dijiste?\"\n\nJana guarda silencio durante un largo rato.\n\nLuego apartó los ojos de tu cara y la dejó caer sobre la mesa.\n\n\"Ella vio las botellas.\"\n\n\"¿Qué botellas?\"\n\n\"De los que nadie bebe delante de los demás. Cera de iglesia en la garganta. Signo de agua pura. Y por dentro...\" Su voz se apagó. \"Algo que transportaron por la noche\".\n\nTe miró de nuevo.\n\n\"Mila sólo puede leer tres letras. Pero puede mentir cuando los adultos se apresuran a ocultarla\".';

  @override
  String get sceneSevenTalkToTavernkeeperHelpedOutput =>
      'La tabernera limpia tres veces el mismo trozo de barra antes de hablar.\n\n«No tenias que ponerte entre ellos y yo.»\n\n«Lo se.»\n\n«Eso no significa que confie en ti.»\n\nBaja el trapo. Debajo, tallado en la madera, hay un pequeno mapa del patio: establo, carbonera, pozo viejo, puerta lateral.\n\n«Pero significa que te dire donde no debes estar si quieres seguir vivo.»\n\nToca la carbonera con un dedo.\n\n«Alli la puerta se cierra desde fuera. Si la nina esta dentro, no la abriras con el hombro sin ruido. Kele lleva una ganzua. Mali Radojica lleva una llave. Radan lleva suficiente carne para que quiza no necesites la llave si lo derribas primero.»\n\nMira hacia una grieta bajo la barra.\n\n«Y si crees que esto termina con una nina, aun eres mas amable de lo que esta sala merece. Llevo un libro porque hombres como Mali Radojica siempre dejan numeros antes que cuerpos. Nombres, cuartos, carros, deudas. Suficiente para mostrar que detras de ellos hay un camino, no solo tres borrachos en una barra.»';

  @override
  String get sceneSevenTavernkeeperBiggerQuestIntroOutput =>
      '«La niña es una», dice la tabernera. «No es poca cosa; simplemente no es la primera.» La tabernera saca un libro fino de una grieta bajo la barra: nombres, deudas, habitaciones pagadas para gente que nunca durmió allí y carros que partieron sin carga. «Rescata a la niña y Mali Radojica lo llamará un malentendido. Llévate también el libro y las botellas marcadas, y tendrá que huir o matar ante testigos. Ahí es cuando hombres como él se equivocan.»';

  @override
  String get sceneSevenInspectBlueRibbonOutput =>
      'La cinta azul está unida al clavo tan alto que el niño no podría dejarla caer accidentalmente.\n\nAlguien se lo quitó del pelo.\n\nSuave o áspero, no lo sabes.\n\nPero sabes que la dejaron donde su madre podría encontrarla si estaba lo suficientemente desesperada como para buscar en el barro.';

  @override
  String get sceneSevenInspectPipeAshOutput =>
      'Las cenizas no son del hogar.\n\nEs demasiado pequeño y gris. Tabaco de pipa, barato, mezclado con algo dulce para tapar la humedad.\n\nLa manga de Kele olía igual cuando se acercó a ti en el bar.';

  @override
  String get sceneSevenInspectCartTracksOutput =>
      'Las huellas de las ruedas no son tan profundas como con la carga completa.\n\nEsto significa que vinieron pesados ​​y quedaron más livianos.\n\nO vinieron vacíos, por lo que se llevaron algo que no ocupa mucho espacio.\n\nUn niño, por ejemplo.\n\nO una caja llena de botellas.';

  @override
  String get sceneSevenSearchStableOutput =>
      'El granero huele a paja mojada y a animales que llevan mucho tiempo raptados o comidos.\n\nEn la esquina, detrás de la silla rota, se pueden ver tres breves rasguños en la madera. No son profundos. El niño podría haberlos hecho con una hebilla, un clavo o un diente de algo que llevaba alrededor del cuello.\n\nDebajo de los arañazos hay una palabra, más prensada que escrita:\n\nMAMÁ\n\nLas letras no son rectas.\n\nPero están vivos.';

  @override
  String get sceneSevenUnlockCoalShedWithBobbyPinOutput =>
      'Paklc entró en la cerradura como una aguja en una vieja herida.\n\nLa cerradura es barata pero complicada. Alguien casi la cambia. No almacenar carbón. El carbón no se escapa.\n\nUna tercera presión sobre la punta produjo un suave clic.\n\nDetrás de la puerta alguien contiene la respiración.';

  @override
  String get sceneSevenUnlockCoalShedWithTavernKeyOutput =>
      'La llave del posadero no sale bien.\n\nEso inmediatamente te dice que el candado no es de ella.\n\nSin embargo, la vieja puerta conoce mejor al viejo gobierno que el nuevo metal. Con suficiente presión, la llave atrapa el borde del mecanismo y abre lo que no debía abrir.';

  @override
  String get sceneSevenForceCoalShedDoorOutput =>
      'Apoyas tu hombro contra la puerta.\n\nSabes inmediatamente que habrá ruido.\n\nLa madera está seca, no como la puerta de una iglesia. Ellos cederán.\n\nPero todos en la posada lo oirán ceder.';

  @override
  String get sceneSevenFindMilaExtendedOutput =>
      'Mila está sentada detrás de los sacos de carbón, atada con una cuerda demasiado grande para sus muñecas pero lo bastante firme para enrojecerle la piel. No llora. Los niños dejan de llorar cuando comprenden que el sonido no cambia a los adultos. Al verte, solo pregunta: «¿Mamá sabe que no me escapé?»';

  @override
  String get sceneSevenAskMilaWhatSheSawOutput =>
      '\"¿Qué viste?\"\n\nMila miró hacia la puerta.\n\nSolo cuando esté seguro de que no responderá, susurre:\n\n\"Botellas\".\n\n\"¿Qué botellas?\"\n\n\"Esos para bendecir. Pero no los usaban los sacerdotes\".\n\nSe tragó la bola de masa.\n\n\"Un hombre tenía botas limpias. Aquí todos tienen barro. Él no\".\n\nLa frase se te queda grabada en la cabeza.\n\nLas personas con botas limpias utilizan las piedras principales.\n\nMara dijo eso.\n\nO dirán.\n\nDe alguna manera la memoria conoce el orden mejor que tú.';

  @override
  String get sceneSevenRescueMilaFightExtendedOutput =>
      'No esperas a que la puerta se abra por completo.\n\nKele entró primero, con una sonrisa preparada. Su sonrisa desaparece cuando su frente golpea el borde del estante.\n\nRadan ocupa el segundo lugar. No hay una buena solución para él. Bastante feo y rápido. Golpean los sacos, el carbón explota en una nube negra, Mila desaparece detrás de la tos y el polvo.\n\n\"¡Abajo!\" gritas.\n\nEsta vez el niño obedece antes de comprender.\n\nMali Radojica se queda en la puerta.\n\nPor supuesto, el líder permanece donde se puede decidir si vale la pena perder la pelea.\n\n\"¿Por el hijo de otra persona?\" pregunta.\n\nNo respondes.\n\nEsa es la respuesta que más le ofende.';

  @override
  String get sceneSevenRescueMilaStealthOutput =>
      'La puerta se abrió sin un sonido lo suficientemente grande como para ser un evento.\n\nMila te ve e inmediatamente se tapa la boca con ambas manos.\n\nChico inteligente.\n\nCortas la cuerda lentamente, fibra a fibra, para que no se rompa de repente. Afuera, Kele cuenta la historia de un hombre que vendía botas. Todos se ríen.\n\nEsa risa te cubre.\n\nConduces a Mila detrás de la madera, debajo de la ventana, por el pasillo que te mostró la posadera con el dedo en la barra.\n\nSólo cuando la posada cierra la puerta detrás de ti, Mila comienza a temblar.';

  @override
  String get sceneSevenRescueMilaDeceptionOutput =>
      '«El comprador ha llegado», dices.\n\nMali Radojica te mira el tiempo suficiente para que entiendas que te matara si parpadeas mal.\n\n«Que comprador?»\n\n«Botas limpias. Piedra en pie. Dijo que no pagara mercancia tocada por manos borrachas.»\n\nKele maldice.\n\nRadan mira sus botas como si acabaran de acusarlo.\n\nMali Radojica no lo cree del todo.\n\nPero bastante gente en la sala conoce bastantes partes de la historia para que la mentira camine.\n\n«Donde?»\n\nSenalas la salida equivocada.\n\nCuando van a comprobarlo, tienes menos de un minuto.\n\nCortas la cuerda de Mila y susurras antes de que corra: «No vayas al hogar. Dile a Jana que la taberna esta perdida. Tiene que llevarte y huir.»';

  @override
  String get sceneSevenPayBandForMilaOutput =>
      '«Di el precio», dices.\n\nMali Radojica nombra demasiado a proposito.\n\nAsi que vacias todo lo que hacia soportable el camino: las monedas pequenas, el anillo fino, la moneda extrana sin rostro de rey, la espada oxidada, la armadura fea sacada de la cueva como un mal presagio.\n\nKele rie hasta que ve que Mali Radojica cuenta.\n\n«Todo eso por una nina?»\n\n«Todo eso por una testigo a la que ya no teneis que alimentar, esconder ni vender antes del amanecer», dices.\n\nMali Radojica mira el monton, luego a Mila.\n\n«Llevatela. Si habla, cobro el doble.»\n\nCortas la cuerda con manos que de pronto parecen ligeras e inutiles.';

  @override
  String get sceneSevenSellMilaToBandOutput =>
      '«La nina es un problema», dices. «Una testigo que todavia puede convertirse en cadaver.»\n\nMila deja de respirar por un pequeno segundo.\n\nMali Radojica te mira como si por fin hubiera encontrado la puerta dentro de tu cara.\n\n«Amenazas u ofreces?»\n\n«Ambas cosas. Pagadme y sigue siendo util para vosotros. Negadlo y nadie poseera lo que vio.»\n\nLa sonrisa de Kele se apaga. Incluso el entiende la forma de esa frase.\n\nMali Radojica paga porque los hombres como el prefieren comprar un pecado antes que compartir su control.\n\nCuando Jana pregunta mas tarde si encontraste a su hija, dices que las huellas terminaron en la lluvia.';

  @override
  String get sceneSevenBandQuestIntroOutput =>
      'Mali Radojica no celebra cuando entiende que ayudaras a la nina.\n\nEso lo hace mas peligroso.\n\nLas personas que disfrutan del mal suelen equivocarse por entusiasmo. Mali Radojica solo cuenta.\n\n«Bien», dice. «Entonces quiza no seas sentimental. Quiza solo quieres saber quien paga mejor.»\n\nKele te entrega un vaso.\n\n«Tenemos trabajo.»\n\nRadan cierra la puerta de la taberna con el hombro.\n\nNo de golpe.\n\nSolo lo suficiente para que sepas que la eleccion ya se ha hecho mas pequena.\n\nMali Radojica continua:\n\n«La nina vio la carga. La tabernera tiene un libro. Jana tiene boca. Tu tienes la cara de un hombre que salio de un pueblo donde la gente ya no revisa tumbas.»\n\nSe inclina mas cerca.\n\n«Esas caras se pagan.»';

  @override
  String get sceneSevenBandQuestCommitOutput =>
      '\"¿Qué obtengo?\"\n\nMali Radojica sonríe por primera vez desde que lo conoces.\n\n\"Ya está. Esa es la pregunta de un hombre adulto.\"\n\nSacó un pequeño rollo de cuero: dos monedas de plata, un paklc, un trozo de cera con un sello de la iglesia y una ficha de madera con una señal de tráfico grabada.\n\n\"Dinero por ahora. Herramientas para esta noche. Y una señal de que nuestros hombres no te despellejarán antes de preguntar quién eres\".\n\nKele levantó su copa.\n\n\"Para un nuevo amigo.\"\n\nLa posadera al otro extremo de la habitación volvió la cabeza.\n\nNo puedes ver su cara.\n\nQuizás sea mejor.';

  @override
  String get sceneSevenBandQuestDoubleAgentOutput =>
      'Tomas el vaso.\n\nNo bebes de inmediato.\n\nMali Radojica se da cuenta de esto pero no dice nada.\n\n\"Bien\", dices. \"Muéstrame la carga\".\n\nKele se rió. Radan perdió el interés. Mali Radojica se queda contigo un momento más.\n\nQuizás él lo sepa.\n\nTal vez haya estado viviendo con traidores el tiempo suficiente como para que cada rostro parezca un problema futuro.\n\nPero la puerta se abrió.\n\nY detrás de la puerta está el camino a Mila.';

  @override
  String get sceneSevenDoubleAgentRescueMilaOutput =>
      'Te llevan hasta Mila porque creen que ya estas comprado.\n\nSolo por eso funciona.\n\nMali Radojica se vuelve hacia las cajas. Kele mira tus manos, no a la nina. Radan bloquea la puerta porque bloquear puertas es la parte de pensar que entiende.\n\nHaces que la traicion parezca obediencia: levantas una botella marcada, dejas que resbale, y mientras Kele maldice el derrame cortas la cuerda de Mila detras de los sacos.\n\n«Puerta lateral», susurras. «Ni hogar ni sala principal. Corre cuando me mueva.»\n\nEntonces te mueves.\n\nNo heroicamente. No limpio. Solo lo bastante pronto para que su plan llegue un aliento tarde.';

  @override
  String get sceneSevenRobEveryoneOutput =>
      'En el caos, es más fácil ser una persona con principios.\n\nLa segunda opción más fácil es ser más rápido que los demás.\n\nTú tomas el rol de pandilla. Coges el libro del posadero. De la mina de carbón se saca lo que hace ruido y lo que abre cerraduras.\n\nDejas a Mila donde todavía respira.\n\nDejas a Jana donde todavía cree que alguien puede regresar.\n\nMali Radojica pensará que el posadero lo ha traicionado. El posadero pensará que Jana ha hablado. Jana sólo sabrá que la puerta no se abrió.\n\nAl tomar el último camino, te das cuenta de que tu bolso pesa más.\n\nY eres más ligero.\n\nEs señal de que perdiste algo que no tenía peso.';

  @override
  String get sceneSevenHandMilaToBuyerOutput =>
      'El cliente no parece un monstruo.\n\nEso es lo peor.\n\nSus botas están limpias. Uñas limpias. El abrigo está seco a pesar de que la lluvia sigue cayendo sobre el tejado de la mina de carbón. Cuando mira a Mila, no mira al niño.\n\nObserva un problema que cambia de manos.\n\nMali Radojica recibió el dinero.\n\nKele no habla.\n\nRadan sostiene la puerta.\n\nMila sólo te mira una vez.\n\nNo supliques.\n\nYa había aprendido que las solicitudes requieren personas y no hay suficientes en esta sala.\n\nEl cliente dice:\n\n\"Inteligente. Los testigos son caros mientras viven\".\n\nEntonces te das cuenta de que nunca sabrás si fue un halago o una amenaza.';

  @override
  String get sceneSevenTavernkeeperAfterHumiliationOutput =>
      'El posadero sólo te mira cuando los hombres están lo suficientemente lejos como para fingir que no están escuchando.\n\n\"¿Necesitas una habitación?\" pregunta.\n\nSu voz es plana.\n\n\"Información.\"\n\n\"Entonces ya le has pagado a la gente equivocada.\"\n\nSe da vuelta para irse, luego se detiene.\n\n\"Pero tal vez por eso eres útil\".\n\nMiró a Jana, la del pañuelo rojo, y luego a la puerta trasera.\n\n\"Su hijo vio algo. La pandilla quiere que se vaya. Quiero saber qué vio antes de que lo vendan, lo entierren o lo traigan de regreso lo suficientemente asustado como para guardar silencio\".\n\n\"¿Por qué debería ayudarte?\"\n\n\"Yo no lo haría.\"\n\nSus ojos finalmente volvieron a los tuyos.\n\n\"Te ayudarías a descubrir por qué la gente con cera de iglesia paga a los perros callejeros\".';

  @override
  String get sceneSevenDemandIntimatePaymentExpandedOutput =>
      'Dejas la plata entre vosotros.\n\n«Más que dinero.»\n\nJana se pone rígida.\n\nNo está sorprendida.\n\nEso es peor.\n\nLa sorpresa significaría que el mundo todavía no ha logrado enseñarle todas las formas en que la ayuda se convierte en deuda. En cambio, simplemente baja la mirada hacia Mila, dormida y acurrucada junto al hogar, con una mano aferrada al chal de Jana como si fuera una cuerda para volver de una pesadilla.\n\n«Cuando esté profundamente dormida», dice Jana.\n\nNo hay ninguna invitación en sus palabras.\n\nSolo una puerta interior que se cierra.\n\nMás tarde, la habitación sobre la taberna huele a humo, lana mojada y jabón barato. La vela arde baja y las sombras se mueven por las paredes como personas que no quieren ser vistas. Jana se quita el chal rojo al final, no porque lo necesite, sino porque es la única parte de ella que todavía se parece a una elección.\n\nNo dice mucho.\n\nTú tampoco.\n\nHay momentos en que el cuerpo intenta hablar más alto que la conciencia. Calor, cercanía, aliento que se quiebra contra un cuello, dedos que buscan apoyo en algo que no es ternura. Todo es real, y precisamente por eso no consigue convertirse en consuelo.\n\nLa ternura no llega. No de una forma capaz de salvar nada. Solo llega un ritmo, cada vez más rápido y más duro, como si ambos intentarais escapar de vuestra propia piel y solo encontrarais la del otro.\n\nEntonces, en el momento en que el cuerpo intenta ahogar el pensamiento, ves la marca.\n\nEn lo alto de su cadera, medio oculta por una vieja cicatriz y el borde de la tela: un círculo atravesado por una línea fina.\n\nNo es un adorno.\n\nNo es una casualidad.\n\nEl mundo se vuelve nítido con tanta brusquedad que se te revuelve el estómago.\n\nLa sensación física y el golpe psíquico chocan en el mismo milisegundo. Tu cuerpo se contrae en un espasmo brutal, pero tu mente no lo sigue. Tu mente permanece clavada en la marca.\n\nEn el instante exacto en que se rompe el dique agrietado del olvido y los recuerdos fríos empiezan a inyectarse violentamente en tu conciencia, tu cuerpo responde con su propia ruptura: ciega, animal, humillantemente viva.\n\nDos erupciones en el mismo aliento: mientras el juramento aterrador de tu orden resuena en tu cabeza, te vacías convulsivamente en su carne, suspendido entre el terror absoluto y el éxtasis crudo.\n\nEl recuerdo no llega como una imagen.\n\nLlega como una orden.\n\nEl chal rojo en el suelo.\n\nCeniza en un cuenco poco profundo.\n\nUna voz de mujer, más joven que la de Jana pero con el mismo cansancio en los huesos:\n\n«No respondas cuando susurre.»\n\nTu mano dibuja el círculo dividido en la ceniza. No como alguien que está aprendiendo el signo. Como alguien que lo repite por milésima vez.\n\nOtra mano, que no es la tuya, o quizá sí, cierra tu puño sobre la ceniza.\n\n«Si recuerdas antes de tiempo, te llevarán de vuelta.»\n\nEntonces el recuerdo se rompe.\n\nLa habitación regresa.\n\nJana te mira sin preguntar. Eso es lo peor. No porque no vea que has cambiado, sino porque ha aprendido que los hombres suelen llevar sus fantasmas a su cama y dejarlos a su lado en silencio.\n\nDespués, la claridad llega fría.\n\nNo como culpa. La culpa es demasiado humana.\n\nEste es un vacío en el que de pronto ves el orden de las cosas: la marca en la llave, la marca en la tela junto a la cueva, la marca en su piel. Alguien no se limitó a pasar por estos lugares. Alguien los marcaba con personas.\n\nY quizá tú eras una de ellas.\n\nJana vuelve a colocarse el chal sobre el hombro.\n\n«Ya he visto esa expresión», dice.\n\n«¿Dónde?»\n\n«En personas que comprenden que no es la primera vez que hacen algo que odian.»';

  @override
  String get sceneSevenDemandIntimatePaymentHideoutOutput =>
      'El escondite vuelve pequenos todos los sonidos.\n\nMila duerme tras unos aros de barril con el chal de Jana bajo la mejilla. La plata espera sobre la caja entre vosotros.\n\n«Mas que dinero», dices.\n\nJana mira primero la trampilla, luego a su hija, midiendo que peligro aun puede sobrevivirse.\n\n«Aqui no», dice. «No donde pueda despertarse y aprender otro precio.»\n\nHay un rincón cubierto por una cortina junto a la vieja prensa. No hay cama. Solo mantas, polvo y la lluvia raspando sobre el cobertizo quemado.\n\nNada parece victoria. Cuando termina, Jana permanece quieta hasta que cambia tu respiracion, luego toca la marca alta en su cadera como si supiera que tus ojos la encontrarian.\n\nUn circulo cortado por una linea.\n\nEl recuerdo se abre en la oscuridad bajo el camino: chal rojo, ceniza en un cuenco bajo, una voz que advierte que no respondas cuando susurre.\n\nJana no pregunta que recordaste.\n\nEn este lugar las deudas se saldan en silencio, porque el ruido es como el camino encuentra a la gente.';

  @override
  String get sceneSevenJanaConsensualIntimacyOutput =>
      'No estás pidiendo nada.\n\nPor eso Jana te encuentra más tarde mientras la posada duerme.\n\n\"No puedo dormir\", dice.\n\n\"Yo tampoco.\"\n\n\"No pedí ayuda\".\n\n\"Lo sé.\"\n\nÉl se queda en la puerta el tiempo suficiente para que ambos cambien el significado del momento. Cuando entra, no cierra la puerta de inmediato. Sólo hace eso cuando ve que no te acercas a ella como un hombre que cree que le deben algo.\n\nLa cercanía que viene después no es pura.\n\nEsta noche no hay nada limpio.\n\nPero no es un cálculo. No es un premio. No es el precio por un niño respirando bajo una manta en la habitación de al lado. Se trata de dos personas adultas que intentan por un corto tiempo no ser sólo lo que el mundo les ha hecho.\n\nMás tarde, a medida que la vela cae más, ves una marca en su cadera.\n\nUn círculo cortado por una línea.\n\nTu respiración se detiene.\n\nJana lo sintió.\n\n\"Lo conoces\", dice.\n\nÉl no pregunta.\n\nEl flashback comienza más suave que la última vez, pero más profundo.\n\nPañuelo rojo. Cenizas. Una voz que dice que los susurros no tienen respuesta. Tu mano dibuja un cartel y luego lo borra antes de que alguien entre.\n\nCuando regresas a la habitación, Jana está sentada a tu lado y mirando al suelo.\n\n\"Yo no lo elegí\", dice.\n\n\"¿Quién te lo dio?\"\n\n\"La gente que pensaba que el cuerpo recuerda más fácilmente que la lengua\".';

  @override
  String get sceneSevenJanaConsensualHideoutOutput =>
      'No pides nada.\n\nPor eso Jana te encuentra mas tarde en el rincon lejano del sotano, cuando Mila por fin deja de sobresaltarse con cada paso encima.\n\n«No puedo dormir», dice Jana.\n\n«Yo tampoco.»\n\nEl escondite no tiene espacio para fingir que esto es limpio. Solo tiene espacio para la honestidad, si ambos hablais bajo.\n\nCuando se acerca, no es pago. No es gratitud. No es seguridad. Son dos personas tomando prestado calor en un lugar hecho para huir.\n\nMas tarde, bajo las vigas bajas, ves la marca en su cadera.\n\nUn circulo cortado por una linea.\n\nJana siente que te detienes.\n\n«La conoces», dice.\n\nEl recuerdo se abre con olor a ceniza y lana mojada. Un chal rojo en el suelo. Una mano cerrando la tuya alrededor del signo antes de que puedas borrarlo.\n\nCuando vuelves a ti, Jana sigue a tu lado.\n\n«La gente se esconde en sotanos», dice. «Las marcas se esconden bajo la piel. Ninguna de las dos cosas significa que se hayan ido.»';

  @override
  String get sceneSevenBestMilaEndingOutput =>
      'Mila se queda dormida con la cara en el regazo de Jana.\n\nJana no duerme.\n\nEl posadero puso un plato de sopa sobre la mesa sin decir palabra y luego otro delante de ti. Es lo primero que nadie te ha cobrado en esta posada.\n\n\"Mali Radojica no lo olvidará\", dice.\n\n\"Yo tampoco.\"\n\n\"Bien. Entonces sois iguales en algo útil.\"\n\nJana miró el libro de deudas, la cinta azul y el niño que respiraba.\n\n\"¿Y ahora qué?\"\n\nEl posadero cerró la puerta con llave.\n\n\"Ahora estamos esperando que las personas que creen que son dueñas de la carretera se den cuenta de que hay otro lado de la carretera\".';

  @override
  String get sceneSevenMilaSavedBandSurvivesOutput =>
      'Mila está viva.\n\nEso es suficiente para Jana.\n\nNo alcanza para una habitación.\n\nMali Radojica ya no está en el bar. La risa de Kele se apagó en la posada. La silla de Radan permaneció volcada, como promesa de que alguien volvería para enderezarla con la cabeza de otra persona.\n\nEl posadero no dice que hiciste lo correcto.\n\nDice:\n\n\"Cierra la puerta cuando duermas\".\n\nEn un lugar como este, es casi lo mismo.';

  @override
  String get sceneSevenMilaReturnedCorruptRewardOutput =>
      'Mila está durmiendo.\n\nJana no lo hace.\n\nEl dinero sigue sobre la mesa, intacto. Parece pequeño en comparación con lo que pediste.\n\n\"A la gente le gusta pensar que se reconoce el mal\", dice Jana en voz baja. \"Cuernos. Hedor. Ojos negros\".\n\nÉl te miró.\n\n\"Sería más fácil si ese fuera el caso\".\n\nNo respondes.\n\nNo hay respuesta que no te pida que seas mejor de lo que eras.';

  @override
  String get sceneSevenBandEndingOutput =>
      'La posada permanece iluminada y pequeña detrás de ti.\n\nTienes dinero en tu bolso. En la manga del paquete. Ficha de carretera en el bolsillo.\n\nDetrás de una pared, Jana aprende cómo suena el silencio después de la última esperanza.\n\nDetrás del otro, la posadera cuenta lo que queda del lugar que alguna vez fue suyo.\n\nMali Radojica camina a tu lado como un hombre que no se apresura porque sabe que el camino esperará.\n\n\"La primera regla\", dice. \"No cargues con la culpa de otra persona si puedes vendérsela a alguien\".\n\nKele se rió.\n\nNo lo haces.\n\nAún.';

  @override
  String get sceneSixChoiceBackDownSecondBear =>
      'Quédate quieto y deja que pase';

  @override
  String get sceneSixSecondBearBackDownOutput =>
      'No buscas un arma. El oso te mide y pasa tan cerca que sientes su aliento. El bosque lo recibe de nuevo y te deja vivo.';

  @override
  String get sceneSixChoiceUseArmorAsBait => 'Usa la armadura como cebo';

  @override
  String get sceneSevenChoiceTalkToBert => 'Habla con Mali Radojica';

  @override
  String get sceneSevenTalkToBertOutput =>
      'Mali Radojica habla más bajo que los demás. Kele ríe por él y Radan vigila la puerta. Nadie necesita explicarte quién decide cuándo desaparece un hombre.';

  @override
  String get sceneSevenChoiceAskBandAboutRoad =>
      'Pregunta a la banda por el camino';

  @override
  String get sceneSevenAskBandAboutRoadOutput =>
      'Mali Radojica dice que el camino del Valle aún existe, pero omite quién cobra por usarlo. Kele menciona la carbonera y vuelve rápido a su copa. Incluso una verdad a medias es una pista.';

  @override
  String get sceneSevenChoiceDrinkWithBand => 'Bebe con ellos';

  @override
  String get sceneSevenDrinkWithBandOutput =>
      'La bebida afloja la lengua y los bolsillos de Kele. Habla de dados, cerraduras y una niña que vio el carro equivocado. Mali Radojica recuerda cuánto bebes.';

  @override
  String get sceneSevenChoiceAskBandAboutMila =>
      'Pregunta directamente a la banda por Mila';

  @override
  String get sceneSevenAskBandAboutMilaDirectOutput =>
      'La sonrisa de Kele dura demasiado. Mali Radojica dice no conocer a ninguna niña, mientras Radan ya mira hacia la puerta trasera. La pregunta te dio una respuesta y te convirtió en objetivo.';

  @override
  String get sceneSevenChoiceTalkDownBand => 'Hazlos retroceder hablando';

  @override
  String get sceneSevenChoiceLetBandSearch => 'Deja que te registren';

  @override
  String get sceneSevenChoiceHideKnife => 'Ocúltales el cuchillo';

  @override
  String get sceneSevenHideKnifeFromBandOutput =>
      'Cubres la empuñadura antes de que Kele se acerque. Un paso, una mentira y el ángulo correcto bastan para desviar su mirada. El cuchillo sigue siendo tuyo y el nombre de Milisa aún no tiene cuerpo.';

  @override
  String get sceneSevenChoiceKnifeTruth => '«Lo encontré junto a un muerto.»';

  @override
  String get sceneSevenChoiceShowLetter => 'Muestra la carta de amor';

  @override
  String get sceneSevenChoiceLieBoughtKnife => 'Miente: compraste el cuchillo';

  @override
  String get sceneSevenChoiceClaimKilledFriend => 'Di que lo mataste';

  @override
  String get sceneSevenChoiceShowStrangeKey => 'Muestra la llave oscura';

  @override
  String get sceneSevenChoiceStealBobbyPin => 'Roba la ganzúa de Kele';

  @override
  String get sceneSevenChoiceGambleBobbyPin => 'Gana la ganzúa a los dados';

  @override
  String get useRoadBobbyPinOutput =>
      'La ganzúa ajena funciona mejor que tu herramienta. No es obra tuya, pero la cerradura no nota la diferencia.';

  @override
  String get sceneSevenChoiceAskJanaLastSeen =>
      'Pregunta a Jana cuándo vio a Mila por última vez';

  @override
  String get sceneSevenChoiceAskJanaTruth => 'Pregunta qué no te ha contado';

  @override
  String get sceneSevenChoiceTalkTavernkeeper => 'Habla con la tabernera';

  @override
  String get sceneSevenChoiceAcceptTavernkeeperQuest =>
      'Saca el libro de deudas como prueba';

  @override
  String get sceneSevenChoiceInspectRibbon => 'Examina la cinta azul';

  @override
  String get sceneSevenChoiceInspectAsh => 'Examina la ceniza de pipa';

  @override
  String get sceneSevenChoiceInspectTracks => 'Examina las huellas del carro';

  @override
  String get sceneSevenChoiceSearchStable => 'Registra el establo';

  @override
  String get sceneSevenChoiceUnlockShedBobbyPin =>
      'Abre la carbonera con la ganzúa';

  @override
  String get sceneSevenChoiceUnlockShedKey =>
      'Abre la carbonera con la llave de la tabernera';

  @override
  String get sceneSevenChoiceForceShed => 'Fuerza la puerta de la carbonera';

  @override
  String get sceneSevenChoiceTellMilaMotherKnows =>
      '«Lo sabe. Te está buscando.»';

  @override
  String get sceneSevenTellMilaMotherKnowsOutput =>
      '«Lo sabe. Te está buscando.» Solo entonces Mila se permite un breve sollozo. Confía lo suficiente para levantarse.';

  @override
  String get sceneSevenChoiceWarnMila => '«Calla si quieres vivir.»';

  @override
  String get sceneSevenWarnMilaOutput =>
      'Mila asiente sin preguntar. Obedecerá, pero ahora te teme casi tanto como a quienes están tras la puerta.';

  @override
  String get sceneSevenChoiceAskMilaSaw => 'Pregunta a Mila qué vio';

  @override
  String get sceneSevenChoiceRescueFight => 'Saca a Mila luchando';

  @override
  String get sceneSevenChoiceRescueStealth => 'Saca a Mila sin que os vean';

  @override
  String get sceneSevenChoiceRescueDeception =>
      'Engaña a la banda con el comprador';

  @override
  String get sceneSevenChoicePayBandForMila => 'Paga a la banda por Mila';

  @override
  String get sceneSevenChoiceSellMilaToBand => 'Vende a Mila a Mali Radojica';

  @override
  String get sceneSevenChoiceDoubleAgentRescueMila =>
      'Traiciona a la banda y saca a Mila';

  @override
  String get sceneSevenChoiceBandCommit => 'Únete de verdad a la banda';

  @override
  String get sceneSevenChoiceBandDoubleAgent =>
      'Acepta el trabajo para traicionarlos';

  @override
  String get sceneSevenChoiceRobEveryone => 'Traiciona a Jana y a la banda';

  @override
  String get sceneSevenChoiceHandMilaBuyer => 'Entrega a Mila al comprador';

  @override
  String get sceneSevenChoiceConsensualIntimacy =>
      'Quédate cuando Jana venga a ti';

  @override
  String get sceneSevenJanaExtendedIntroOutput =>
      'Jana no parece una mujer esperando ser rescatada.\n\nParece una mujer que ya ha contado a todas las personas en la habitación y ha decidido que ninguna le pertenece.\n\nLleva un pañuelo rojo hasta los hombros. No es una decoración. Está dispuesta con demasiado cuidado, como la cortina de una ventana por la que no quieres que nadie mire. Hay color en su rostro, pero no lo suficiente como para ocultar su cansancio. Sus ojos están pintados de oscuro, no para hacerlos más hermosos, sino para que sea más difícil para la gente ver cuánto tiempo ha estado despierta.\n\n\"Si vienes a preguntar cuánto cuesto, pregunta cuándo está vivo mi hijo\", dice.\n\nNo lo digas en voz alta.\n\nNo es necesario.\n\nEn el pub hay frases que todo el mundo oye incluso cuando las susurran.';

  @override
  String get sceneSevenBandArrivesAtCoalShedOutput =>
      'La conversación termina cuando la grava mojada cruje frente a la carbonera. Un par de pasos se detiene ante la puerta. Otro se mueve bajo la ventana. Un tercero permanece atrás, donde puede vigilar ambas salidas. La voz de Kele atraviesa la madera: «Una charla muy larga para alguien que solo venía por carbón.» Mali Radojica le ordena callar. El picaporte empieza a girar. Han venido por Mila.';

  @override
  String get sceneEightTitle => 'Escena 8 - Canción en el viejo vado';

  @override
  String get sceneEightBody =>
      'El camino de la taberna desciende hacia el Valle antes de que el Valle te muestre una sola casa.\n\nPrimero llega el agua, moliendo piedra tras los sauces. El barro se aferra a tus botas. El aire huele a conchas, madera mojada y algo dulce que no pertenece al río.\n\nDespués oyes una canción. Tras la curva hay un carro de mercader volcado; la mercancía está dispersa, pero no se la han llevado. Un hombre delgado con un abrigo verde que fue caro se sienta en el eje, con sangre en el labio y una pandereta de cuerda rota.\n\n«Nešo», dice. «Pero Nešo es para madres, deudas y quienes quieren arrestarme. Tú llámame Shonelica. Y ahora que somos amigos, ayúdame a recuperar a mi hermana antes de que empiece a parecer desesperado.»';

  @override
  String get sceneEightChoiceObserveShonelica =>
      'Observa al hombre y el carro antes de acercarte';

  @override
  String get sceneEightObserveShonelicaOutput =>
      'No te acercas aún. Su voz sigue el tono, pero su pie no, y sus ojos vuelven a los sauces. Dos bolsas de cobre siguen bajo el carro. Ladrones comunes no las dejarían. Se llevaron a alguien y una bolsa pequeña; dispersaron lo demás para que el ataque pareciera sencillo.';

  @override
  String get sceneEightChoiceAskWhatHappened => '«¿Qué ocurrió?»';

  @override
  String get sceneEightAskWhatHappenedOutput =>
      '«Eran cuatro», dice Nešo. Dos lo sujetaron mientras el cuarto se llevaba a Dunja, su hermana. Ella lo empujó bajo el carro antes de que la ataran y la llevaran hacia el agua. Su sonrisa permanece, pero su voz deja de actuar. «No se llevaron la plata.»';

  @override
  String get sceneEightChoiceAskNickname =>
      '«¿Por qué te haces llamar Shonelica?»';

  @override
  String get sceneEightAskNicknameOutput =>
      '«Porque Nešo suena a un hombre que te debe dos monedas y una disculpa. Shonelica suena a uno al que perdonarás ambas.» Te estudia. «Y tú pareces necesitar un nombre elegido por ti.» Las palabras golpean donde no hay herida. Es lo bastante listo para no preguntar.';

  @override
  String get sceneEightChoiceRobShonelica => 'Róbale y sigue adelante';

  @override
  String get sceneEightRobShonelicaOutput =>
      'Tomas su cobre, un broche de plata y el último frasco de perfume intacto. Al buscar la pandereta, la aprieta contra el pecho. «No vale nada.» — «Entonces no la echarás de menos.» No canta cuando te marchas. Quedan un hombre sin hermana y una canción sin voz.';

  @override
  String get sceneEightChoiceRefuseQuest => '«No tengo tiempo.»';

  @override
  String get sceneEightRefuseQuestOutput =>
      'Nešo asiente como si le hubieras dicho la hora. «Nadie tiene tiempo hasta que desaparece alguien suyo.» La canción vuelve a tu espalda. Ahora es peor, no porque su voz sea más débil, sino porque sabe que nadie escucha.';

  @override
  String get sceneEightChoiceAcceptForPayment => '«Ayudaré si pagas.»';

  @override
  String get sceneEightAcceptForPaymentOutput =>
      'Nešo no finge ofensa. Ofrece seis monedas de plata, dos broches que puede vender como plata a quien no muerda el metal y la deuda de un posadero del Valle Bajo. «Devuelve viva a Dunja y elige con qué parte de mi futuro cobrarte.»';

  @override
  String get sceneEightChoiceAcceptWithoutPayment =>
      '«Ayudaré. Guarda tu dinero.»';

  @override
  String get sceneEightAcceptWithoutPaymentOutput =>
      'Por primera vez Nešo te mira sin sonreír. «No des a un hombre como yo razones para confiar en ti. Nos volvemos insoportables.» Toma la pandereta y se levanta pese al dolor. «Bien. Entonces pago acompañándote.»';

  @override
  String get sceneEightChoiceAskKidnappers => 'Pregunta por los secuestradores';

  @override
  String get sceneEightAskAboutKidnappersOutput =>
      'Uno era corpulento, otro tosía y otro olía a miel quemada. El cuarto tenía una cicatriz sobre la ceja izquierda y canas solo en un lado. Lo llamaban Vidan. El nombre no abre recuerdos, pero tu cuerpo responde antes que tu mente: reconocimiento sin imagen.';

  @override
  String get sceneEightChoiceAskDunjaBag => 'Pregunta qué llevaba Dunja';

  @override
  String get sceneEightAskAboutDunjaBagOutput =>
      'Solo tomaron la bolsa amarilla de Dunja: hilo, agujas, tintes, un espejo y sal azul usada para telas y moho. Dejaron plata y perfumes. Se llevaron a una mujer y algo que casi nadie sabría vender. El ataque ya tiene forma, pero aún no motivo.';

  @override
  String get sceneEightChoiceSearchCart => 'Registra el carro y el suelo';

  @override
  String get sceneEightSearchCartOutput =>
      'Encuentras barro pálido de conchas trituradas, semilla de junco mojada y una manga rota manchada de resina negra que huele a humo dulce. «No es tabaco», dice Nešo. «Sé cómo queda la gente tras respirarlo demasiado.»';

  @override
  String get sceneEightChoiceFollowTrail =>
      'Sigue las huellas entre los sauces';

  @override
  String get sceneEightFollowPartialTrailOutput =>
      'Las huellas desaparecen donde alguien esparció ceniza sobre tierra húmeda, pero quedan rastros de resina en las ramas. Más allá del último sauce hay una choza inclinada. Detrás, oculta por una cerca tejida, crece una huerta demasiado verde y demasiado escondida.';

  @override
  String get sceneEightChoiceApproachTomaHut => 'Acércate a la choza inclinada';

  @override
  String get sceneEightApproachTomaHutOutput =>
      'Un anciano te espera antes de la puerta, azada en una mano y pipa de barro en la otra. El humo huele como la manga rota. «Habéis perdido el camino.» Nešo mira las hileras. «Y usted ha encontrado el verano.» El anciano solo te mira a ti. La azada se mueve como advertencia.';

  @override
  String get sceneEightChoiceAskTomaGarden => 'Pregunta a Toma por la huerta';

  @override
  String get sceneEightAskTomaGardenOutput =>
      'Toma lo llama medicina, pero las últimas hileras se pudren. «Necesito sal azul contra el hongo.» La sonrisa de Nešo muere. «Dunja llevaba sal azul.» La mano del anciano se tensa, no porque conozca a Dunja, sino porque conoce a quien buscaría lo que ella llevaba.';

  @override
  String get sceneEightChoiceInspectGarden => 'Examina las plantas';

  @override
  String get sceneEightInspectTomaGardenOutput =>
      'Menta, ajenjo y milenrama cubren el exterior para satisfacer una mirada desde el camino. Detrás, tallos cerosos sangran resina oscura por cortes en la raíz. Toma no cosecha esas plantas como medicina: las ordeña. Una torta de resina lleva la misma tela grasa del carro.';

  @override
  String get sceneEightChoiceSearchTomaHut => 'Registra la choza';

  @override
  String get sceneEightSearchTomaHutOutput =>
      'Bajo una tabla hallas balanzas, pesas, paquetes encerados y un mapa con dos sauces partidos junto al agua. Detrás dice: «cuatro tortas—viejo vado; dos bolsas—hombre de la cicatriz; sal azul—doble medida». Toma llena la puerta. «No sabes qué ves.» — «Sé bastante.»';

  @override
  String get sceneEightChoiceConfrontTomaTrade =>
      '«¿Quién compra tu resina de Soñador?»';

  @override
  String get sceneEightConfrontTomaTradeOutput =>
      'Toma admite fabricar resina para los hombres del río. Les dijo que los tintoreros ambulantes llevan sal azul y ofreció doble medida por una bolsa. «Nunca les dije que tomaran a una mujer.» Nešo se acerca. «Solo describiste qué bolsa buscar.» Toma no tiene respuesta que lo absuelva.';

  @override
  String get sceneEightChoiceThreatenTomaGarden =>
      'Amenaza con quemar el cultivo';

  @override
  String get sceneEightThreatenTomaGardenOutput =>
      'Sostienes una lámpara apagada sobre la tela seca. «Una chispa y medio Valle verá tu secreto.» Su azada cae. «Viejo campamento de barca, orilla norte, dos sauces partidos por un rayo. Vidan los dirige.» Toma baja la mirada cuando dices que Dunja no es mercancía. «Para él, sí.»';

  @override
  String get sceneEightChoiceBargainToma =>
      'Promete sal azul si Dunja sobrevive';

  @override
  String get sceneEightBargainWithTomaOutput =>
      '«Si vuelve viva, podrás hablar con ella. Si no, no tendrás ni un grano.» Toma calcula el valor del cultivo y señala el viejo vado, advirtiendo de una campana entre los juncos. Fuera Nešo dice: «No prometiste darle la sal.» — «Prometí una conversación.»';

  @override
  String get sceneEightChoiceMakeTomaUnderstand =>
      '«No tomaron una bolsa. Tomaron a una mujer.»';

  @override
  String get sceneEightMakeTomaUnderstandOutput =>
      '«No lo sabía», dice Toma. «Ahora sí. Eso cambia lo que hagas después.» Al fin da la ubicación y un cuchillo de injertar; el pasador de la jaula es blando. Nešo no le da las gracias: no se las ha ganado. Pero toma el cuchillo.';

  @override
  String get sceneEightChoiceFindCamp => 'Encuentra el viejo vado';

  @override
  String get sceneEightFindRiverCampOutput =>
      'Dos sauces partidos esconden el campamento: cuatro hombres, dos chozas, una barca muerta y una jaula hecha con piezas de carro. Dunja está atada pero erguida. Vidan permanece junto al fuego. Algo en ti se mueve antes de verle bien. Tu cuerpo lo recuerda.';

  @override
  String get sceneEightChoiceObserveCamp => 'Observa el campamento';

  @override
  String get sceneEightObserveBanditCampOutput =>
      'Desde los juncos aprendes las posiciones, la barca y la cuerda del viejo torno, capaz de caer entre el fuego y la jaula. La cerradura es pequeña y el pasador blando. Dunja ya sacó una aguja del dobladillo y trabaja la cuerda. No espera rescate. Fabrica tiempo.';

  @override
  String get sceneEightChoiceRecognizeVidan => 'Estudia al bandido familiar';

  @override
  String get sceneEightRecognizeVidanOutput =>
      'Vidan toca tres veces su cuchillo y el mundo se pliega: lluvia, cuerda mojada, cajas con cera de iglesia. Tu voz antigua ordena que la última no cruce. Tu mano corta la línea; tres cajas y botellas brillantes desaparecen en la crecida. Alguien grita tu nombre, pero el recuerdo lo traga.';

  @override
  String get sceneEightChoiceAskVidanMemory => '«¿De dónde te conozco?»';

  @override
  String get sceneEightAskVidanMemoryOutput =>
      'Vidan te reconoce. «Vado Gris. Siete noches antes de la iglesia. Sujeté la barca para tu gente: botas limpias, cera de iglesia, cajas. Luego cortaste la línea, quemaste el libro y mandaste media bendición río abajo.» Te creía muerto. Ahora sabe que muchos pagarán por saber que se equivocaban.';

  @override
  String get sceneEightChoiceShowKeyVidan => 'Muestra a Vidan la llave oscura';

  @override
  String get sceneEightShowKeyToVidanOutput =>
      'La sonrisa de Vidan muere al ver la llave. «Guárdala.» No sabe qué abre, pero conoce la marca. «Quienes llevan ese signo no abren puertas. Deciden quién queda detrás.» Dunja nota que el jefe duda por primera vez.';

  @override
  String get sceneEightChoicePreparedFight => 'Ataca con un plan';

  @override
  String get sceneEightPreparedFightSuccessOutput =>
      'No atacas a cuatro hombres, sino su disposición. El torno cae por el campamento; Dunja clava la aguja en la mano del guardia y la pandereta rota de Nešo roba miradas. Tu cuerpo lee la finta de Vidan. Al acabar, dos han muerto, otro no puede huir y Vidan está desarmado. Dunja abre su propia jaula. «Llegáis tarde», dice antes de abrazar a Nešo.';

  @override
  String get sceneEightChoiceRecklessFight => 'Ataca sin preparación';

  @override
  String get sceneEightRecklessFightDeathOutput =>
      'Te mueves antes de entender sus posiciones. Ese es todo el error. Tu cuerpo recuerda la lucha, pero no puede inventar sangre, armadura ni un ángulo que no estudiaste. Caes al agua mientras Nešo grita el nombre de Dunja. Vidan dice: «Debió seguir muerto.» El río se lleva lo demás.';

  @override
  String get sceneEightChoiceShonelicaDistract =>
      'Haz que Shonelica los distraiga con una canción';

  @override
  String get sceneEightShonelicaDistractionOutput =>
      'Nešo sale cantando algo insultantemente alegre. «¡Busco cuatro bandidos, una hermana y un público con criterios bajísimos!» Dos van hacia él, Vidan gira y el guardia ríe. Dunja no. Oye a su hermano cantar los versos en orden equivocado y busca la bisagra. Está lista.';

  @override
  String get sceneEightChoiceUnlockCage => 'Fuerza la cerradura de la jaula';

  @override
  String get sceneEightUnlockCageOutput =>
      'La ganzúa entra mientras Nešo canta. Dunja sujeta la puerta antes de que chirríe, cruza los juncos y recupera su bolsa. Vidan gira cuando su pañuelo desaparece. Te reconoce. Alzas un dedo como una vieja orden. Pasa un aliento sin alarma. Basta.';

  @override
  String get sceneEightChoiceCutCagePin => 'Corta el pasador de la jaula';

  @override
  String get sceneEightCutCagePinOutput =>
      'Tu cuchillo trabaja bajo el pasador mientras Dunja presiona desde el otro lado con la aguja. «A la de tres.» Se rompe antes de dos. Ella se escurre cuando Nešo falla una nota tan mal que las risas cubren el metal al caer al barro.';

  @override
  String get sceneEightChoiceNegotiateBlueSalt => 'Negocia con la sal azul';

  @override
  String get sceneEightNegotiateBlueSaltOutput =>
      'Afirmas que Toma no puede usar la sal sin Dunja. «La sal azul mata raíces si se usa mal», miente ella sin dudar. Vidan la libera porque una persona viva le sirve más que una muerta, no porque recuerde que es humana. Los bandidos y el negocio de Toma sobreviven con ella.';

  @override
  String get sceneEightChoiceRansomDunja => 'Paga el rescate de Dunja';

  @override
  String get sceneEightRansomDunjaOutput =>
      'Dejas monedas y equipo valioso en el barro. Vidan cuenta todo dos veces y abre la jaula. «Si habla de nosotros—» — «Entonces se la vendiste al hombre equivocado.» Por un instante ve un recuerdo antiguo en tu cara y libera a Dunja.';

  @override
  String get sceneEightChoiceTakeBanditCut =>
      'Acepta el dinero de Vidan y vete';

  @override
  String get sceneEightTakeBanditCutOutput =>
      'Vidan te lanza una bolsa pesada. Toma recibe sal, ellos resina y tú una razón para olvidar la orilla. Dunja mira sin suplicar. Tomas el dinero mientras la canción de Nešo aún cree distraerlos para ti. No sabe que debía distraerte del hombre que llevas dentro.';

  @override
  String get sceneEightChoiceSpareVidan => 'Perdona a Vidan';

  @override
  String get sceneEightSpareVidanOutput =>
      'Vidan avisará a la red de que vives, pero da el nombre del hombre de botas limpias: Orven, ahora en el Valle Bajo. Le quitas el cuchillo y lo sueltas. «Aún cometes el mismo error: dejas testigos.» Desaparece antes de que decidas si fue amenaza o consejo.';

  @override
  String get sceneEightChoiceKillVidan => 'Mata a Vidan';

  @override
  String get sceneEightKillVidanOutput =>
      'Vidan conoce la elección antes de verla. «Sabía que no te lo quitaron todo.» No suplica. Terminas rápido. Al limpiar el cuchillo ves a un Vidan joven sujetando la barca. Entonces lo dejaste vivo. Ahora no. No sabes qué versión de ti fue el error.';

  @override
  String get sceneEightChoiceAskDunjaBlueSalt =>
      'Pregunta a Dunja por la sal azul';

  @override
  String get sceneEightDunjaBlueSaltRevealOutput =>
      'Dunja vacía la bolsa y abre el dobladillo para sacar un segundo paquete. Mintió sobre más sal para que la necesitaran viva. «¿Quién les dijo lo que llevaba?» pregunta. Tú y Nešo cruzáis una mirada. La verdad pesa más que el paquete.';

  @override
  String get sceneEightChoiceReturnBlueSalt => 'Devuelve la sal azul a Dunja';

  @override
  String get sceneEightReturnBlueSaltOutput =>
      'Das el paquete a Dunja. Toma puede perder el cultivo y los bandidos hallar otro productor. «Qué bonito cuando una buena acción lo arregla todo», dice Nešo. Dunja le da un codazo. «No arregló todo, pero me arregló a mí.» Menos que victoria. Suficiente.';

  @override
  String get sceneEightChoiceGiveSaltToma => 'Entrega la sal azul a Toma';

  @override
  String get sceneEightGiveBlueSaltToTomaOutput =>
      'Toma toma el paquete como si recuperara el aliento. Nešo ya no sonríe. «No era su trato.» Toma trae plata, resina y una ficha de comerciantes fluviales. «Para el camino.» — «Por la debilidad ajena», responde Dunja. La huerta parece más verde porque sabes qué será.';

  @override
  String get sceneEightChoiceDestroyOperation =>
      'Destruye la sal y la huerta de Toma';

  @override
  String get sceneEightDestroyTomaOperationOutput =>
      'Echas la sal al río y quemas solo las hileras ocultas, no la choza que guarda los años y comida de Toma. Las hojas arden con humo negro y dulce. «Podía haber parado», dice. «No lo hiciste.» Tal vez acabaste un comercio, no la red, pero este cultivo no envenenará más noches.';

  @override
  String get sceneEightChoiceTakeReward => 'Acepta la recompensa prometida';

  @override
  String get sceneEightTakeShonelicaRewardOutput =>
      'Nešo pone seis monedas sobre el cofre. Sin regateo ni broches falsos. «Dije seis.» Dunja anuda la cuerda de la pandereta; le tiemblan las manos, pero el nudo aguanta. Tomas el dinero. «No te acostumbres», dice Nešo. «Shonelica tiene reputación.»';

  @override
  String get sceneEightChoiceRefuseLateReward =>
      'Rechaza finalmente la recompensa';

  @override
  String get sceneEightRefuseLateRewardOutput =>
      'La plata queda en el cofre. Dunja intenta llamarla pago por sangre y equipo, pero te niegas. Al fin la devuelve. «Bien. Entonces te debemos un favor», dice. «Suele salir más caro.»';

  @override
  String get sceneEightChoiceAcceptShonelicaContact =>
      'Acepta la canción y el contacto de Nešo';

  @override
  String get sceneEightShonelicaAllyOutput =>
      'Nešo te da una ficha de madera con una pandereta. En el mercado bajo tres campanas, muéstrala a la mujer que vende botellas vacías. Dunja arregla la cuerda mientras él canta sobre un hombre sin nombre que cortó el río antes de que el río lo cortara. No te gusta lo bien que suena ni que tu cuerpo conozca la melodía.';

  @override
  String get sceneEightChoiceLeaveForValley => 'Continúa hacia el Valle';

  @override
  String get sceneEightLeaveForValleyOutput =>
      'El río queda atrás, pero no su sonido. Vado Gris. Siete noches antes de la iglesia. Cortaste la cuerda y alguien intentó borrarte por ello. Techos, chimeneas y tres caminos aparecen en la niebla. Orven está en algún lugar; quizá ya sepan que camina un muerto. Entras sin nombre, pero ya no sin rastro.';
}
