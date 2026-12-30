import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scripta/models/character_expression.dart';
import 'package:scripta/widgets/animated_character_portrait.dart';

void main() {
  test('all 20 Valerija and MP expression WebP files exist on disk', () {
    expect(ValerijaExpression.values, hasLength(10));
    expect(MpExpression.values, hasLength(10));

    for (final expr in ValerijaExpression.values) {
      expect(
        File(expr.assetPath).existsSync(),
        isTrue,
        reason: 'Missing asset ${expr.assetPath}',
      );
    }
    for (final expr in MpExpression.values) {
      expect(
        File(expr.assetPath).existsSync(),
        isTrue,
        reason: 'Missing asset ${expr.assetPath}',
      );
    }
  });

  testWidgets('AnimatedCharacterPortrait crossfades when expression changes', (
    tester,
  ) async {
    CharacterExpressionSpec current = MpExpression.disorientedFog;

    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, setState) {
            return Scaffold(
              body: Column(
                children: [
                  AnimatedCharacterPortrait(expression: current, height: 180),
                  ElevatedButton(
                    onPressed: () =>
                        setState(() => current = MpExpression.memoryFlash),
                    child: const Text('TRIGGER_MEMORY'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );

    expect(
      find.byKey(ValueKey<String>(MpExpression.disorientedFog.assetPath)),
      findsOneWidget,
    );

    await tester.tap(find.text('TRIGGER_MEMORY'));
    await tester.pumpAndSettle();

    expect(
      find.byKey(ValueKey<String>(MpExpression.memoryFlash.assetPath)),
      findsOneWidget,
    );
  });
}
