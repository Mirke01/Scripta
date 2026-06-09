import 'package:flutter/material.dart';

class FpTutorialView extends StatefulWidget {
  const FpTutorialView({super.key});

  @override
  State<FpTutorialView> createState() => _FpTutorialViewState();
}

class _FpTutorialViewState extends State<FpTutorialView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Fp Tutorial')));
  }
}
