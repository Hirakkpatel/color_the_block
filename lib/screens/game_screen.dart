import 'package:flutter/material.dart';

import '../domain/game_controller.dart';
import '../widgets/color_palette.dart';
import '../widgets/game_controls.dart';
import '../widgets/puzzle_grid.dart';
import '../widgets/win_banner.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late final GameController _controller;

  @override
  void initState() {
    super.initState();
    _controller = GameController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 448),
            child: ListenableBuilder(
              listenable: _controller,
              builder: (context, _) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                  child: Column(
                    children: [
                      Text(
                        'Color the Blocks',
                        style: Theme.of(context).textTheme.headlineMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Match the numbered groups',
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 32),
                      PuzzleGrid(controller: _controller),
                      const SizedBox(height: 32),
                      ColorPalette(controller: _controller),
                      const SizedBox(height: 32),
                      GameControls(controller: _controller),
                      if (_controller.showWin) ...[
                        const SizedBox(height: 24),
                        const WinBanner(),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
