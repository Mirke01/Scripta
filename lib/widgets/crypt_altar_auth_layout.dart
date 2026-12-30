import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:scripta/common_functions/show_language_dialog.dart';
import 'package:scripta/l10n/app_localizations.dart';

class CryptAltarColors {
  static const obsidian = Color(0xFF050404);
  static const hearthDeep = Color(0xFF240F06);
  static const hearthMid = Color(0xFF110906);
  static const sheetSurface = Color(0xE0100C0A);
  static const copper = Color(0xFFE8771A);
  static const copperDark = Color(0xFFC95608);
  static const amber = Color(0xFFFFAB40);
  static const softGold = Color(0xFFD7BFA0);
  static const parchment = Color(0xFFF2E3C6);
  static const muted = Color(0xFFA99579);
}

/// Smooth cinematic fade + subtle vertical slide transition between Login and Register.
Route<T> buildCryptAltarRoute<T>(Widget page, {String? routeName}) {
  return PageRouteBuilder<T>(
    settings: routeName != null ? RouteSettings(name: routeName) : null,
    transitionDuration: const Duration(milliseconds: 260),
    reverseTransitionDuration: const Duration(milliseconds: 220),
    pageBuilder: (_, _, _) => page,
    transitionsBuilder: (_, animation, _, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.03),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

class CryptAltarAuthLayout extends StatefulWidget {
  final Widget sheetChild;
  final double logoHeight;

  const CryptAltarAuthLayout({
    super.key,
    required this.sheetChild,
    this.logoHeight = 126,
  });

  @override
  State<CryptAltarAuthLayout> createState() => _CryptAltarAuthLayoutState();
}

class _CryptAltarAuthLayoutState extends State<CryptAltarAuthLayout>
    with SingleTickerProviderStateMixin {
  late final AnimationController _emberController;
  late final bool _isTestBinding;

  @override
  void initState() {
    super.initState();
    _isTestBinding = WidgetsBinding.instance.runtimeType.toString().contains(
      'Test',
    );
    _emberController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 14),
    );
    if (!_isTestBinding) {
      _emberController.repeat();
    }
  }

  @override
  void dispose() {
    _emberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final localeCode = Localizations.localeOf(
      context,
    ).languageCode.toUpperCase();
    final disableAnimations =
        _isTestBinding || (MediaQuery.maybeDisableAnimationsOf(context) ?? false);

    return Scaffold(
      backgroundColor: CryptAltarColors.obsidian,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. Deep Crypt Hearth Radial Background
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0, -0.52),
                radius: 1.05,
                colors: [
                  CryptAltarColors.hearthDeep,
                  CryptAltarColors.hearthMid,
                  CryptAltarColors.obsidian,
                ],
                stops: [0.0, 0.48, 1.0],
              ),
            ),
          ),

          // 2. Floating Rising Ember Particles
          IgnorePointer(
            child: disableAnimations
                ? CustomPaint(painter: _CryptEmberPainter(progress: 0.35))
                : AnimatedBuilder(
                    animation: _emberController,
                    builder: (_, _) => CustomPaint(
                      painter: _CryptEmberPainter(
                        progress: _emberController.value,
                      ),
                    ),
                  ),
          ),

          // 3. Foreground Hero + Smoked Obsidian Sheet
          SafeArea(
            bottom: false,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 540;

                final verticalPadding = isWide
                    ? 40.0 + MediaQuery.viewInsetsOf(context).bottom
                    : 12.0;

                return SingleChildScrollView(
                  padding: EdgeInsets.only(
                    top: 12,
                    left: isWide ? 24 : 0,
                    right: isWide ? 24 : 0,
                    bottom: isWide
                        ? 28 + MediaQuery.viewInsetsOf(context).bottom
                        : 0,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: math.max(
                        0.0,
                        constraints.maxHeight - verticalPadding,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: isWide
                          ? MainAxisAlignment.center
                          : MainAxisAlignment.spaceBetween,
                      children: [
                          // Language Pill Row
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(999),
                                  onTap: () => showLanguageDialog(context),
                                  child: ConstrainedBox(
                                    constraints: const BoxConstraints(
                                      minWidth: 48,
                                      minHeight: 40,
                                    ),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xBF0A0705),
                                        borderRadius: BorderRadius.circular(
                                          999,
                                        ),
                                        border: Border.all(
                                          color: CryptAltarColors.amber
                                              .withValues(alpha: 0.38),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(
                                            Icons.language,
                                            size: 15,
                                            color: CryptAltarColors.amber,
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            localeCode,
                                            style: const TextStyle(
                                              color: CryptAltarColors.amber,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                              letterSpacing: 0.8,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // Hero Sigil + Epigraph
                          Padding(
                            padding: const EdgeInsets.fromLTRB(24, 6, 24, 22),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: CryptAltarColors.copper
                                            .withValues(alpha: 0.22),
                                        blurRadius: 46,
                                        spreadRadius: 4,
                                      ),
                                    ],
                                  ),
                                  child: ColorFiltered(
                                    // Removes pure-black background pixels cleanly on both Web and Mobile
                                    colorFilter: const ColorFilter.matrix(
                                      <double>[
                                        1, 0, 0, 0, 0, // R
                                        0, 1, 0, 0, 0, // G
                                        0, 0, 1, 0, 0, // B
                                        1.45, 0.55, 0.2, 0, -12, // Alpha
                                      ],
                                    ),
                                    child: Image.asset(
                                      'assets/images/scripta_logo.png',
                                      height: widget.logoHeight,
                                      fit: BoxFit.contain,
                                      errorBuilder: (_, _, _) => const Icon(
                                        Icons.auto_stories,
                                        size: 72,
                                        color: CryptAltarColors.copper,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    maxWidth: 340,
                                  ),
                                  child: Text(
                                    l10n.authEpigraph,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontFamily: 'Georgia',
                                      fontStyle: FontStyle.italic,
                                      fontSize: 13.5,
                                      height: 1.4,
                                      color: CryptAltarColors.softGold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Smoked Obsidian Bottom / Center Panel
                          Center(
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: isWide ? 450 : double.infinity,
                              ),
                            child: _buildSmokedPanel(
                              context,
                              isWide: isWide,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSmokedPanel(BuildContext context, {required bool isWide}) {
    final borderRadius = isWide
        ? BorderRadius.circular(26)
        : const BorderRadius.vertical(top: Radius.circular(28));
    final bottomSafePadding = isWide
        ? 26.0
        : math.max(24.0, MediaQuery.paddingOf(context).bottom + 18.0);

    return Container(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: [
          BoxShadow(
            color: CryptAltarColors.copper.withValues(alpha: 0.16),
            blurRadius: 38,
            offset: const Offset(0, -10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: Container(
            padding: EdgeInsets.fromLTRB(22, 24, 22, bottomSafePadding),
            decoration: BoxDecoration(
              color: CryptAltarColors.sheetSurface,
              borderRadius: borderRadius,
              border: isWide
                  ? Border.all(
                      color: CryptAltarColors.copper.withValues(alpha: 0.65),
                      width: 1.5,
                    )
                  : const Border(
                      top: BorderSide(
                        color: CryptAltarColors.copper,
                        width: 2.0,
                      ),
                    ),
            ),
            child: widget.sheetChild,
          ),
        ),
      ),
    );
  }
}

class CryptGoogleTopButton extends StatelessWidget {
  final String label;
  final bool enabled;
  final VoidCallback onPressed;

  const CryptGoogleTopButton({
    super.key,
    required this.label,
    required this.enabled,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              CryptAltarColors.copper.withValues(alpha: 0.22),
              const Color(0xE61E140E),
            ],
          ),
          border: Border.all(
            color: CryptAltarColors.amber.withValues(alpha: 0.58),
            width: 1.2,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: enabled ? onPressed : null,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: CryptAltarColors.amber.withValues(alpha: 0.16),
                    ),
                    child: const Text(
                      'G',
                      style: TextStyle(
                        fontFamily: 'Georgia',
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                        color: CryptAltarColors.amber,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      label,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: CryptAltarColors.parchment,
                        fontWeight: FontWeight.w700,
                        fontSize: 14.5,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CryptPrimaryFlameButton extends StatelessWidget {
  final String label;
  final bool isLoading;
  final VoidCallback onPressed;

  const CryptPrimaryFlameButton({
    super.key,
    required this.label,
    required this.isLoading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: const LinearGradient(
            colors: [
              CryptAltarColors.copperDark,
              Color(0xFFF08C2B),
              CryptAltarColors.copperDark,
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: CryptAltarColors.copper.withValues(alpha: 0.34),
              blurRadius: 18,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            disabledBackgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            foregroundColor: const Color(0xFF090503),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: isLoading ? null : onPressed,
          child: isLoading
              ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.4,
                    color: Color(0xFF090503),
                  ),
                )
              : Text(
                  label,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.6,
                  ),
                ),
        ),
      ),
    );
  }
}

InputDecoration buildCryptInputDecoration({
  required String label,
  required String hint,
  required IconData prefixIcon,
  Widget? suffixIcon,
}) {
  final enabledBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: BorderSide(
      color: CryptAltarColors.amber.withValues(alpha: 0.24),
    ),
  );
  return InputDecoration(
    filled: true,
    fillColor: Colors.white.withValues(alpha: 0.045),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
    labelText: label,
    hintText: hint,
    labelStyle: const TextStyle(color: CryptAltarColors.muted, fontSize: 13.5),
    floatingLabelStyle: const TextStyle(
      color: CryptAltarColors.amber,
      fontWeight: FontWeight.w600,
    ),
    hintStyle: TextStyle(
      color: CryptAltarColors.muted.withValues(alpha: 0.55),
      fontSize: 13.5,
    ),
    prefixIcon: Icon(prefixIcon, color: CryptAltarColors.copper, size: 20),
    suffixIcon: suffixIcon,
    border: enabledBorder,
    enabledBorder: enabledBorder,
    focusedBorder: enabledBorder.copyWith(
      borderSide: const BorderSide(color: CryptAltarColors.amber, width: 1.6),
    ),
  );
}

class _EmberSpec {
  final double xFactor;
  final double startY;
  final double speed;
  final double radius;
  final double sway;
  final Color color;

  const _EmberSpec(
    this.xFactor,
    this.startY,
    this.speed,
    this.radius,
    this.sway,
    this.color,
  );
}

class _CryptEmberPainter extends CustomPainter {
  final double progress;

  const _CryptEmberPainter({required this.progress});

  static const List<_EmberSpec> _embers = [
    _EmberSpec(0.14, 0.85, 1.0, 1.8, 12.0, Color(0xAAFFAB40)),
    _EmberSpec(0.24, 0.42, 0.7, 2.2, 16.0, Color(0xBBE8771A)),
    _EmberSpec(0.35, 0.68, 1.2, 1.5, 9.0, Color(0x99FFD180)),
    _EmberSpec(0.48, 0.92, 0.8, 2.4, 18.0, Color(0xCCE8771A)),
    _EmberSpec(0.57, 0.31, 1.1, 1.6, 11.0, Color(0x99FFAB40)),
    _EmberSpec(0.66, 0.76, 0.9, 2.1, 15.0, Color(0xBBE8771A)),
    _EmberSpec(0.77, 0.54, 1.3, 1.7, 10.0, Color(0xAAFFC470)),
    _EmberSpec(0.86, 0.88, 0.75, 2.3, 14.0, Color(0xBBE8771A)),
    _EmberSpec(0.19, 0.22, 0.95, 1.4, 8.0, Color(0x88FFAB40)),
    _EmberSpec(0.72, 0.19, 0.85, 1.9, 13.0, Color(0x99E8771A)),
    _EmberSpec(0.42, 0.49, 1.15, 1.5, 9.0, Color(0x88FFD180)),
    _EmberSpec(0.91, 0.38, 1.05, 1.6, 11.0, Color(0x99FFAB40)),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final glowPaint = Paint()
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);

    for (var i = 0; i < _embers.length; i++) {
      final e = _embers[i];
      final t = (e.startY - progress * e.speed) % 1.0;
      final normalizedY = t < 0 ? t + 1.0 : t;
      // Fade in near bottom and fade out near top
      final edgeFade = math.sin(normalizedY * math.pi).clamp(0.0, 1.0);
      final dx =
          e.xFactor * size.width +
          math.sin((progress * 2 * math.pi) + i) * e.sway;
      final dy = normalizedY * size.height * 0.78;

      glowPaint.color = e.color.withValues(alpha: 0.28 * edgeFade);
      paint.color = e.color.withValues(alpha: 0.82 * edgeFade);

      final offset = Offset(dx, dy);
      canvas.drawCircle(offset, e.radius * 2.1, glowPaint);
      canvas.drawCircle(offset, e.radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _CryptEmberPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
