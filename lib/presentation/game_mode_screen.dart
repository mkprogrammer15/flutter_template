import 'package:flutter/material.dart';

class GameModeScreen extends StatelessWidget {
  const GameModeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Game Mode')),
      body: const Center(child: Text('Game Mode Screen')),
    );
  }
}
