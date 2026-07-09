import 'package:flutter/material.dart';

import 'abcd_game/view/abcd_game_page.dart';
import 'game/game.dart';
import 'fruits_game/fruits_game.dart';
import 'numbers_game/numbers_game.dart';
import 'l10n/l10n.dart';

class GameSelectionPage extends StatelessWidget {
  const GameSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/images/home_page_grass.png',
                fit: BoxFit.fill,
                alignment: Alignment.bottomCenter,
              ),
            ),
            SafeArea(
              child: Center(
                child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                     Flexible(
                      flex: 1,
                      child: FittedBox(
                        child: Text(
                          l10n.gameSelectionTitle,
                          style: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                blurRadius: 10.0,
                                color: Colors.black,
                                offset: Offset(3.0, 3.0),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Flexible(
                      flex: 4,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: AspectRatio(
                              aspectRatio: 0.8,
                              child: GameSelectionButton(
                                title: l10n.appClockGame,
                                page: const GamePage(),
                                imagePath: 'assets/images/clock_selection.png',
                              ),
                            ),
                          ),
                          const SizedBox(width: 20),
                          Flexible(
                            child: AspectRatio(
                              aspectRatio: 0.8,
                              child: GameSelectionButton(
                                title: l10n.gameSelectionAbcd,
                                page: const AbcdGamePage(),
                                imagePath: 'assets/images/abcd_selection.png',
                              ),
                            ),
                          ),
                          const SizedBox(width: 20),
                          Flexible(
                            child: AspectRatio(
                              aspectRatio: 0.8,
                              child: GameSelectionButton(
                                title: l10n.gameSelectionNumbers,
                                page: const NumbersGamePage(),
                                imagePath: 'assets/images/1234_selection.png',
                              ),
                            ),
                          ),
                          const SizedBox(width: 20),
                          Flexible(
                            child: AspectRatio(
                              aspectRatio: 0.8,
                              child: GameSelectionButton(
                                title: l10n.gameSelectionFruits,
                                page: const FruitsGamePage(),
                                imagePath: 'assets/fruits/apple.png', // Using apple image for now
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Back button moved to top-left
                  ],
                ),
                ),
              ),
            ),
            Positioned(
              top: 16,
              left: 16,
              child: SafeArea(child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(l10n.backButton),
              )),
            ),
          ],
        ),
    );
  }
}

class GameSelectionButton extends StatelessWidget {
  const GameSelectionButton({
    super.key,
    required this.title,
    required this.page,
    required this.imagePath,
  });

  final String title;
  final Widget page;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => page,
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.amber, width: 4),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            Expanded(
              flex: 4,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                alignment: Alignment.center,
                child: FittedBox(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
    ));
  }
}
