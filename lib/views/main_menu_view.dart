import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart'; // Uvezen lokalizacioni paket
import 'package:scripta/models/game_save_snapshot.dart';
import 'package:scripta/sevices/auth/auth_service.dart';
import 'package:scripta/common_functions/show_language_dialog.dart';
import 'package:scripta/sevices/local_storage_service.dart';

enum MenuActions { logout }

// Funkcija za prikazivanje dialoga kada korisnik pritisne na tri tacke u gornjem desnom uglu
Future<bool> showLogOutDialog(BuildContext context) {
  return showDialog<bool>(
    context: context,
    builder: (context) {
      final localizations = AppLocalizations.of(context)!;

      return AlertDialog(
        backgroundColor: Colors.black.withValues(),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Colors.orangeAccent, width: 2),
        ),
        title: Text(
          localizations.signOutTitle,
          style: const TextStyle(
            color: Colors.orangeAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          localizations.logoutConfirmation,
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(false);
            },
            child: Text(
              localizations.cancel,
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(true);
            },
            child: Text(
              localizations.logout,
              style: const TextStyle(
                color: Colors.orangeAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      );
    },
  ).then(
    // miricV: Ovo je za hendlovanje opcionog booleana. U principu sta se desava: Korisnicima ce se prikazati dva dugmeta kada
    // stisnu log out iz padajuceg menija. Medjutim, sta se desava ako odluce da pritisnu van ta dva dugmeta da bi cancel-ova akciju? Ovo je odgovor
    (value) => value ?? false,
  );
}

class MainMenuView extends StatefulWidget {
  const MainMenuView({super.key});

  @override
  State<MainMenuView> createState() => _MainMenuViewState();
}

class _MainMenuViewState extends State<MainMenuView> {
  static const _sheetBackgroundColor = Color(0xFF0D0A08);
  static const _sheetTileColor = Color(0xFF15110E);
  static const _sheetBorderColor = Color(0x44FFAB40);

  // Varijabla koja cuva ucitanu reklamu
  RewardedAd? _rewardedAd;

  // Ad unit Id -> Napravljen preko Admob-a
  final String _adUnitId = 'ca-app-pub-2134870293550647/9903379516';

  @override
  void initState() {
    super.initState();
    _loadRewardedAd(); // Ucitavamo reklamu cim se ucita Main Menu
  }

  @override
  void dispose() {
    _rewardedAd?.dispose(); // Ne zaboravi memory management
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // miricV: Cilj ovog Scaffold-a jeste da vrati izgled Glavnog menija i da korisniku omoguci pocetak/load igre, izbor kampanje ili chaptera, kao i da mu omoguci
    //         menjanje podesavanje igrice.
    // AppBar           -> Providna gornja traka sa stilizovanim naslovom i padajucim menijem za odjavu sa sistema.
    // PopupMenuButton  -> Dugme sa tri tacke koje na selekciju otvara dijalog za odjavu.
    // Body             -> Pozadina i sredisnji sadrzaj organizovani radi slojevitog prikaza.
    // Stack            -> Omogucava postavljanje elemenata menija direktno preko pozadinske slike logotipa.
    // Positioned.fill  -> Siri pozadinsku sliku (ili placeholder tekst u slucaju greske) preko celog ekrana.
    // Center           -> Pozicionira karticu sa opcijama menija tacno na sredinu ekrana.
    // ConstrainedBox   -> Ogranicava sirinu glavnog menija na maksimalno 480 piksela radi konzistentnosti na tabletima.
    // Card             -> Poluprovidna crna kartica koja daje vizuelni kontrast i odvaja opcije od pozadinske slike.
    // Column           -> Vertikalno poravnava naslov igre i sva akciona dugmad jedno ispod drugog unutar kartice.
    // Text (Scripta)   -> Glavni stilizovani naslov igre sa narandzastim akcentom i efektom senke u pozadini.
    // New Game Button  -> Pokrece modalni prozor sa dna ekrana za odabir slobodnog slota i pocetak nove partije.
    // Load Game Button -> Otvara listu postojecih slotova sa dna ekrana za ucitavanje prethodno sacuvanog progresa.
    // Select Campaign  -> Dugme za izbor kampanje koje je trenutno onemoguceno (disabled) i vizuelno zakljucano.
    // Chapter Select   -> Dugme za izbor pojedinacnih poglavlja. Trenutno su samo dva dostupna. mp_ch1(who am I) i fp_ch1(TODO: dati ime poglavlju)
    // Settings Button  -> Otvara brza podesavanja sa dna ekrana gde je za sada predvidjena izmena jezika aplikacije.
    // Support Button   -> Otvara alert dialog, koji korisniku omogucava da dobrovoljno pogleda reklamu
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          AppLocalizations.of(context)!.mainMenuTitle,
          style: const TextStyle(
            color: Colors.orangeAccent,
            fontWeight: FontWeight.w700,
            shadows: [
              Shadow(
                blurRadius: 6.0,
                color: Colors.black54,
                offset: Offset(0, 2),
              ),
            ],
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.orangeAccent),
        actions: [
          PopupMenuButton<MenuActions>(
            color: Colors.black.withValues(),
            onSelected: (value) async {
              switch (value) {
                case MenuActions.logout:
                  final shouldLogOut = await showLogOutDialog(context);
                  if (shouldLogOut) {
                    await AuthService.firebase().logOut();
                    if (context.mounted) {
                      Navigator.of(
                        context,
                      ).pushNamedAndRemoveUntil(loginRoute, (_) => false);
                    }
                  }
              }
            },
            itemBuilder: (context) {
              return [
                PopupMenuItem<MenuActions>(
                  value: MenuActions.logout,
                  child: Text(
                    AppLocalizations.of(context)!.logout,
                    style: const TextStyle(
                      color: Colors.orangeAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ];
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/scripta_logo.png',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey.shade200,
                  child: const Center(
                    child: Opacity(
                      opacity: 0.08,
                      child: FittedBox(
                        fit: BoxFit.cover,
                        child: Text(
                          'LOGO PLACEHOLDER',
                          style: TextStyle(
                            fontSize: 120,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Card(
                color: Colors.black.withValues(alpha: 0.55),
                elevation: 4,
                margin: const EdgeInsets.all(16),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Scripta',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.orangeAccent,
                          fontWeight: FontWeight.w700,
                          shadows: const [
                            Shadow(
                              blurRadius: 6.0,
                              color: Colors.black54,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      // New game dugme
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orangeAccent,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 20,
                          ),
                        ),
                        onPressed: () => _showNewGameSlots(context),
                        icon: const Icon(Icons.add),
                        label: Text(AppLocalizations.of(context)!.newGame),
                      ),
                      const SizedBox(height: 8),
                      // Load game dugme
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orangeAccent,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 20,
                          ),
                        ),
                        onPressed: () => _showLoadGameSlots(context),
                        icon: const Icon(Icons.folder_open),
                        label: Text(AppLocalizations.of(context)!.loadGame),
                      ),
                      const SizedBox(height: 8),
                      // Select Campaign dugme
                      ElevatedButton.icon(
                        style: ButtonStyle(
                          backgroundColor:
                              WidgetStateProperty.resolveWith<Color?>((states) {
                                if (states.contains(WidgetState.disabled)) {
                                  return Colors.orange.shade700.withValues(
                                    alpha: 0.6,
                                  );
                                }
                                return Colors.orangeAccent;
                              }),
                          foregroundColor:
                              WidgetStateProperty.resolveWith<Color?>((states) {
                                return Colors.black87;
                              }),
                          padding: WidgetStateProperty.all(
                            const EdgeInsets.symmetric(
                              vertical: 14,
                              horizontal: 20,
                            ),
                          ),
                        ),
                        onPressed: null,
                        icon: const Icon(Icons.flag),
                        label: Text(
                          AppLocalizations.of(context)!.selectCampaignLocked,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Chapter select dugme
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orangeAccent,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 20,
                          ),
                        ),
                        onPressed: () => _showChapters(context),
                        icon: const Icon(Icons.book),
                        label: Text(
                          AppLocalizations.of(context)!.chapterSelect,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Settings dugme
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orangeAccent,
                          foregroundColor: Colors.black,
                        ),
                        onPressed: () => _showSettings(context),
                        icon: const Icon(Icons.settings),
                        label: Text(AppLocalizations.of(context)!.settings),
                      ),
                      const SizedBox(height: 16),
                      const Divider(color: Colors.orangeAccent, thickness: 0.5),
                      const SizedBox(height: 8),
                      // Dugme za podrsku
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          foregroundColor: Colors.orangeAccent,
                          side: const BorderSide(color: Colors.orangeAccent),
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 20,
                          ),
                        ),
                        onPressed: () => _showSupportDialog(context),
                        icon: const Icon(Icons.local_cafe),
                        label: Text(
                          AppLocalizations.of(
                            context,
                          )!.menuSupportDevs, // Izmena ovde
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _loadRewardedAd() {
    if (kIsWeb ||
        (defaultTargetPlatform != TargetPlatform.android &&
            defaultTargetPlatform != TargetPlatform.iOS)) {
      return;
    }
    RewardedAd.load(
      adUnitId: _adUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          debugPrint('$ad loaded.');
          if (mounted) {
            setState(() {
              _rewardedAd = ad;
            });
          }
        },
        onAdFailedToLoad: (LoadAdError error) {
          debugPrint('RewardedAd failed to load: $error');
          setState(() {
            _rewardedAd = null;
          });
        },
      ),
    );
  }

  void _showRewardedAd() {
    if (_rewardedAd == null) {
      debugPrint('Warning: attempt to show rewarded before loaded.');
      // Opciono: Prikazi neki mali SnackBar da se reklama jos ucitava
      return;
    }

    _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (ad) =>
          debugPrint('ad onAdShowedFullScreenContent.'),
      onAdDismissedFullScreenContent: (ad) {
        debugPrint('$ad onAdDismissedFullScreenContent.');
        ad.dispose();
        _loadRewardedAd(); // Odmah ucitaj novu za sledeci put
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        debugPrint('$ad onAdFailedToShowFullScreenContent: $error');
        ad.dispose();
        _loadRewardedAd();
      },
    );

    _rewardedAd!.setImmersiveMode(true);
    _rewardedAd!.show(
      onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
        debugPrint(
          'Korisnik je odgledao reklamu do kraja i zaradio nagradu: ${reward.amount}',
        );
      },
    );

    _rewardedAd =
        null; // Resetuj varijablu da bi se sprecilo duplo prikazivanje iste reklame
  }

  void _showSupportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final isAdReady = _rewardedAd != null;

            final localizations = AppLocalizations.of(context)!;

            return AlertDialog(
              backgroundColor: Colors.black.withValues(),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(color: Colors.orangeAccent, width: 2),
              ),
              title: Row(
                // Sklonjen const
                children: [
                  const Icon(Icons.local_cafe, color: Colors.orangeAccent),
                  const SizedBox(width: 10),
                  Text(
                    localizations.menuSupportTitle,
                    style: const TextStyle(
                      color: Colors.orangeAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              content: Text(
                // Sklonjen const
                localizations.menuSupportDesc,
                style: const TextStyle(color: Colors.white70, fontSize: 16),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(
                    localizations.menuSupportLater,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orangeAccent,
                    foregroundColor: Colors.black,
                    disabledBackgroundColor: Colors.orangeAccent.withValues(),
                    disabledForegroundColor: Colors.black38,
                  ),
                  onPressed: isAdReady
                      ? () {
                          Navigator.of(context).pop();
                          _showRewardedAd();
                        }
                      : null,
                  icon: isAdReady
                      ? const Icon(Icons.play_arrow)
                      : const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.black38,
                          ),
                        ),
                  label: Text(
                    isAdReady
                        ? localizations.menuSupportWatchAd
                        : localizations.menuSupportLoading,
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showNewGameSlots(BuildContext context) {
    final parentContext = context;
    showModalBottomSheet<void>(
      context: parentContext,
      backgroundColor: _sheetBackgroundColor,
      barrierColor: Colors.black87,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
      ),
      builder: (sheetContext) {
        var previewsFuture = _newGameSlotPreviews();
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return _MenuSheetSurface(
              child: FutureBuilder<List<_NewGameSlotPreview>>(
                future: previewsFuture,
                builder: (context, snapshot) {
                  final previews = snapshot.data;
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          AppLocalizations.of(context)!.createNewGameTitle,
                          style: _sheetTitleStyle(context),
                        ),
                      ),
                      if (!snapshot.hasData)
                        const Padding(
                          padding: EdgeInsets.all(24),
                          child: CircularProgressIndicator(
                            color: Colors.orangeAccent,
                          ),
                        )
                      else
                        ListView.builder(
                          shrinkWrap: true,
                          itemCount: LocalStorageService.gameSlotCount,
                          itemBuilder: (context, index) {
                            final gameSlot = index + 1;
                            final preview = previews![index];
                            return _sheetTile(
                              leading: Icons.save_outlined,
                              title: Text(
                                '${AppLocalizations.of(context)!.newSlot} $gameSlot',
                                style: _sheetPrimaryTextStyle(context),
                              ),
                              subtitle: Text(
                                preview.isAllocated
                                    ? AppLocalizations.of(
                                        context,
                                      )!.allocatedSlot
                                    : _slotPreview(preview.snapshot),
                                style: _sheetSecondaryTextStyle(context),
                              ),
                              trailing: preview.isAllocated
                                  ? _sheetActionButton(
                                      context,
                                      label: AppLocalizations.of(
                                        context,
                                      )!.deleteSlot,
                                      isDestructive: true,
                                      onPressed: () async {
                                        final shouldDelete =
                                            await _confirmDeleteGameSlot(
                                              parentContext,
                                            );
                                        if (!shouldDelete) return;

                                        await LocalStorageService.deleteGameSlot(
                                          gameSlot,
                                        );
                                        setSheetState(() {
                                          previewsFuture =
                                              _newGameSlotPreviews();
                                        });
                                      },
                                    )
                                  : _sheetActionButton(
                                      context,
                                      label: AppLocalizations.of(
                                        context,
                                      )!.start,
                                      onPressed: () async {
                                        await LocalStorageService.startNewGameSlot(
                                          gameSlot,
                                        );
                                        if (sheetContext.mounted) {
                                          Navigator.of(sheetContext).pop();
                                        }
                                        if (parentContext.mounted) {
                                          Navigator.of(
                                            parentContext,
                                          ).pushNamed(introSceneRoute);
                                        }
                                      },
                                    ),
                            );
                          },
                        ),
                    ],
                  );
                },
              ),
            );
          },
        );
      },
    );
  }

  void _showLoadGameSlots(BuildContext context) {
    final parentContext = context;
    showModalBottomSheet<void>(
      context: parentContext,
      backgroundColor: _sheetBackgroundColor,
      barrierColor: Colors.black87,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
      ),
      builder: (sheetContext) {
        return _MenuSheetSurface(
          child: FutureBuilder<List<GameSaveSnapshot?>>(
            future: _manualGameSlotPreviews(),
            builder: (context, snapshot) {
              final previews = snapshot.data;
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      AppLocalizations.of(context)!.loadGameTitle,
                      style: _sheetTitleStyle(context),
                    ),
                  ),
                  if (!snapshot.hasData)
                    const Padding(
                      padding: EdgeInsets.all(24),
                      child: CircularProgressIndicator(
                        color: Colors.orangeAccent,
                      ),
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      itemCount: LocalStorageService.gameSlotCount,
                      itemBuilder: (context, index) {
                        final gameSlot = index + 1;
                        final preview = previews![index];
                        return _sheetTile(
                          leading: Icons.folder_open,
                          title: Text(
                            'Slot $gameSlot',
                            style: _sheetPrimaryTextStyle(context),
                          ),
                          subtitle: Text(
                            _slotPreview(preview),
                            style: _sheetSecondaryTextStyle(context),
                          ),
                          trailing: _sheetActionButton(
                            context,
                            label: AppLocalizations.of(context)!.load,
                            onPressed: preview == null
                                ? null
                                : () {
                                    Navigator.of(sheetContext).pop();
                                    _showManualLoadSlots(
                                      parentContext,
                                      gameSlot,
                                    );
                                  },
                          ),
                        );
                      },
                    ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  Future<bool> _confirmDeleteGameSlot(BuildContext context) async {
    final localizations = AppLocalizations.of(context)!;
    return await showDialog<bool>(
          context: context,
          builder: (dialogContext) {
            return AlertDialog(
              backgroundColor: _sheetBackgroundColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              title: Text(
                localizations.deleteSlotConfirmationTitle,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              content: Text(
                localizations.deleteSlotConfirmationMessage,
                style: const TextStyle(color: Colors.white70),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: Text(
                    localizations.cancel,
                    style: const TextStyle(color: Colors.orangeAccent),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(true),
                  child: Text(
                    localizations.deleteSlot,
                    style: const TextStyle(
                      color: Colors.redAccent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            );
          },
        ) ??
        false;
  }

  Future<bool> _confirmDeleteManualSave(BuildContext context) async {
    final localizations = AppLocalizations.of(context)!;
    return await showDialog<bool>(
          context: context,
          builder: (dialogContext) {
            return AlertDialog(
              backgroundColor: _sheetBackgroundColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              title: Text(
                localizations.deleteSaveConfirmationTitle,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              content: Text(
                localizations.deleteSaveConfirmationMessage,
                style: const TextStyle(color: Colors.white70),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: Text(
                    localizations.cancel,
                    style: const TextStyle(color: Colors.orangeAccent),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(true),
                  child: Text(
                    localizations.deleteSlot,
                    style: const TextStyle(
                      color: Colors.redAccent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            );
          },
        ) ??
        false;
  }

  void _showManualLoadSlots(BuildContext context, int gameSlot) {
    final parentContext = context;
    showModalBottomSheet<void>(
      context: parentContext,
      backgroundColor: _sheetBackgroundColor,
      barrierColor: Colors.black87,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
      ),
      builder: (sheetContext) {
        var manualSavesFuture = LocalStorageService.getManualSaveSnapshots(
          gameSlot,
        );
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return _MenuSheetSurface(
              child: FutureBuilder<List<GameSaveSnapshot?>>(
                future: manualSavesFuture,
                builder: (context, snapshot) {
                  final manualSaves = snapshot.data;
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          '${AppLocalizations.of(context)!.loadGameTitle} - Slot $gameSlot',
                          style: _sheetTitleStyle(context),
                        ),
                      ),
                      if (!snapshot.hasData)
                        const Padding(
                          padding: EdgeInsets.all(24),
                          child: CircularProgressIndicator(
                            color: Colors.orangeAccent,
                          ),
                        )
                      else
                        ListView.builder(
                          shrinkWrap: true,
                          itemCount: LocalStorageService.manualSaveSlotCount,
                          itemBuilder: (context, index) {
                            final manualSaveSlot = index + 1;
                            final manualSave = manualSaves![index];
                            return _sheetTile(
                              leading: Icons.save,
                              title: Text(
                                '${AppLocalizations.of(context)!.saveSlot} $manualSaveSlot',
                                style: _sheetPrimaryTextStyle(context),
                              ),
                              subtitle: Text(
                                _slotPreview(manualSave),
                                style: _sheetSecondaryTextStyle(context),
                              ),
                              trailing: manualSave == null
                                  ? _sheetActionButton(
                                      context,
                                      label: AppLocalizations.of(context)!.load,
                                      onPressed: null,
                                    )
                                  : Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        _sheetActionButton(
                                          context,
                                          label: AppLocalizations.of(
                                            context,
                                          )!.deleteSlot,
                                          isDestructive: true,
                                          onPressed: () async {
                                            final shouldDelete =
                                                await _confirmDeleteManualSave(
                                                  parentContext,
                                                );
                                            if (!shouldDelete) return;

                                            await LocalStorageService.deleteManualSave(
                                              gameSlot,
                                              manualSaveSlot,
                                            );
                                            setSheetState(() {
                                              manualSavesFuture =
                                                  LocalStorageService.getManualSaveSnapshots(
                                                    gameSlot,
                                                  );
                                            });
                                          },
                                        ),
                                        const SizedBox(width: 8),
                                        _sheetActionButton(
                                          context,
                                          label: AppLocalizations.of(
                                            context,
                                          )!.load,
                                          onPressed: () async {
                                            await LocalStorageService.setActiveGameSlot(
                                              gameSlot,
                                            );
                                            if (sheetContext.mounted) {
                                              Navigator.of(sheetContext).pop();
                                            }
                                            if (parentContext.mounted) {
                                              Navigator.of(
                                                parentContext,
                                              ).pushNamed(
                                                manualSave.routeName,
                                                arguments: manualSave,
                                              );
                                            }
                                          },
                                        ),
                                      ],
                                    ),
                            );
                          },
                        ),
                    ],
                  );
                },
              ),
            );
          },
        );
      },
    );
  }

  void _showSettings(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: _sheetBackgroundColor,
      barrierColor: Colors.black87,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
      ),
      builder: (context) {
        return _MenuSheetSurface(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  AppLocalizations.of(context)!.settings,
                  style: _sheetTitleStyle(context),
                ),
              ),
              _sheetTile(
                leading: Icons.language,
                title: Text(
                  AppLocalizations.of(context)!.language,
                  style: _sheetPrimaryTextStyle(context),
                ),
                subtitle: Text(
                  // miricV: Dohvatamo kod trenutnog jezika (sr, en, es) i prikazujemo lep tekst korisniku
                  Localizations.localeOf(context).languageCode == 'sr'
                      ? 'Srpski'
                      : Localizations.localeOf(context).languageCode == 'es'
                      ? 'Español'
                      : 'English',
                  style: _sheetSecondaryTextStyle(context),
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  showLanguageDialog(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _showChapters(BuildContext context) async {
    final activeGameSlot = await LocalStorageService.getActiveGameSlot();
    if (!context.mounted) {
      return;
    }
    if (activeGameSlot == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.startOrLoadGameSlotFirst),
        ),
      );
      return;
    }

    Navigator.of(context).pushNamed(chapterSelectRoute);
  }

  Future<List<_NewGameSlotPreview>> _newGameSlotPreviews() async {
    final previews = <_NewGameSlotPreview>[];
    for (var slot = 1; slot <= LocalStorageService.gameSlotCount; slot++) {
      previews.add(
        _NewGameSlotPreview(
          isAllocated: await LocalStorageService.hasGameSlotData(slot),
          snapshot: await LocalStorageService.getLatestSnapshotForGameSlot(
            slot,
          ),
        ),
      );
    }
    return previews;
  }

  Future<List<GameSaveSnapshot?>> _manualGameSlotPreviews() async {
    final previews = <GameSaveSnapshot?>[];
    for (var slot = 1; slot <= LocalStorageService.gameSlotCount; slot++) {
      previews.add(
        await LocalStorageService.getLatestManualSaveSnapshotForGameSlot(slot),
      );
    }
    return previews;
  }

  String _slotPreview(GameSaveSnapshot? snapshot) {
    if (snapshot == null) {
      return AppLocalizations.of(context)!.emptySlot;
    }

    final savedAt = snapshot.savedAt.toLocal().toString();
    final timestamp = savedAt.length >= 16 ? savedAt.substring(0, 16) : savedAt;
    final progress = (snapshot.progress * 100).round();
    return '$timestamp - $progress%';
  }

  TextStyle _sheetTitleStyle(BuildContext context) {
    return Theme.of(context).textTheme.titleMedium!.copyWith(
      color: Colors.orangeAccent,
      fontWeight: FontWeight.w700,
    );
  }

  TextStyle _sheetPrimaryTextStyle(BuildContext context) {
    return Theme.of(context).textTheme.bodyLarge!.copyWith(
      color: Colors.white,
      fontWeight: FontWeight.w600,
    );
  }

  TextStyle _sheetSecondaryTextStyle(BuildContext context) {
    return Theme.of(
      context,
    ).textTheme.bodyMedium!.copyWith(color: Colors.white70);
  }

  Widget _sheetTile({
    required IconData leading,
    required Widget title,
    required Widget subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _sheetTileColor,
        border: Border.all(color: _sheetBorderColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        iconColor: Colors.orangeAccent,
        leading: Icon(leading),
        title: title,
        subtitle: subtitle,
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }

  Widget _sheetActionButton(
    BuildContext context, {
    required String label,
    required VoidCallback? onPressed,
    bool isDestructive = false,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isDestructive
            ? Colors.transparent
            : Colors.orangeAccent,
        side: isDestructive
            ? const BorderSide(color: Colors.redAccent)
            : BorderSide.none,
        disabledBackgroundColor: Colors.orangeAccent.withValues(alpha: 0.25),
        foregroundColor: isDestructive ? Colors.redAccent : Colors.black,
        disabledForegroundColor: Colors.white54,
      ),
      onPressed: onPressed,
      child: Text(label),
    );
  }
}

class _NewGameSlotPreview {
  const _NewGameSlotPreview({
    required this.isAllocated,
    required this.snapshot,
  });

  final bool isAllocated;
  final GameSaveSnapshot? snapshot;
}

class _MenuSheetSurface extends StatelessWidget {
  const _MenuSheetSurface({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: _MainMenuViewState._sheetBackgroundColor,
        padding: const EdgeInsets.only(top: 8, bottom: 12),
        child: child,
      ),
    );
  }
}
