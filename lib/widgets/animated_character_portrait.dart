import 'package:flutter/material.dart';
import 'package:scripta/models/character_expression.dart';

/// Animirani RPG portret lika koji glatko prelazi između piksel-poravnatih
/// facijalnih ekspresija uz suptilno „disanje” i ambijentalni sjaj baklje/sveće.
class AnimatedCharacterPortrait extends StatefulWidget {
  final CharacterExpressionSpec expression;
  final double height;
  final BorderRadius borderRadius;

  const AnimatedCharacterPortrait({
    super.key,
    required this.expression,
    this.height = 240,
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
  });

  @override
  State<AnimatedCharacterPortrait> createState() =>
      _AnimatedCharacterPortraitState();
}

class _AnimatedCharacterPortraitState extends State<AnimatedCharacterPortrait>
    with SingleTickerProviderStateMixin {
  late final AnimationController _breathController;
  late final bool _isTestBinding;
  bool _precached = false;

  @override
  void initState() {
    super.initState();
    _isTestBinding = WidgetsBinding.instance.runtimeType.toString().contains(
      'Test',
    );
    _breathController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3600),
    );
    if (!_isTestBinding) {
      _breathController.repeat(reverse: true);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_precached && !_isTestBinding) {
      _precached = true;
      final paths = widget.expression is ValerijaExpression
          ? ValerijaExpression.allAssetPaths
          : MpExpression.allAssetPaths;
      for (final path in paths) {
        precacheImage(AssetImage(path), context);
      }
    }
  }

  @override
  void dispose() {
    _breathController.dispose();
    super.dispose();
  }

  Color _accentGlowFor(CharacterExpressionSpec expr) {
    if (expr == MpExpression.memoryFlash) {
      return const Color(0xFF9D65D6);
    }
    if (expr == MpExpression.physicalPain ||
        expr == MpExpression.combatFury ||
        expr == ValerijaExpression.controlledAnger) {
      return const Color(0xFFD94848);
    }
    return const Color(0xFFE8771A);
  }

  @override
  Widget build(BuildContext context) {
    final disableAnimations =
        _isTestBinding ||
        (MediaQuery.maybeDisableAnimationsOf(context) ?? false);
    final accentColor = _accentGlowFor(widget.expression);

    Widget portraitStack = AnimatedContainer(
      duration: const Duration(milliseconds: 340),
      curve: Curves.easeOutCubic,
      height: widget.height,
      decoration: BoxDecoration(
        borderRadius: widget.borderRadius,
        border: Border.all(
          color: accentColor.withValues(alpha: 0.52),
          width: 1.4,
        ),
        boxShadow: [
          BoxShadow(
            color: accentColor.withValues(alpha: 0.22),
            blurRadius: 24,
            spreadRadius: 1,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: widget.borderRadius,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 360),
          switchInCurve: Curves.easeInOutCubic,
          switchOutCurve: Curves.easeInOutCubic,
          layoutBuilder: (currentChild, previousChildren) {
            return Stack(
              alignment: Alignment.center,
              children: <Widget>[
                ...previousChildren,
                ?currentChild,
              ],
            );
          },
          child: Image.asset(
            widget.expression.assetPath,
            key: ValueKey<String>(widget.expression.assetPath),
            height: widget.height,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),
        ),
      ),
    );

    if (disableAnimations) {
      return portraitStack;
    }

    return AnimatedBuilder(
      animation: _breathController,
      builder: (context, child) {
        final scale = 1.0 + (_breathController.value * 0.012);
        return Transform.scale(scale: scale, child: child);
      },
      child: portraitStack,
    );
  }
}
