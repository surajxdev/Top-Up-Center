import 'package:flutter/material.dart';

import '../models/game.dart';

/// Gradient + icon artwork for a game. Fills whatever space it is given.
class GameThumbnail extends StatelessWidget {
  const GameThumbnail({
    super.key,
    required this.game,
    this.iconSize = 44,
    this.borderRadius = 16,
  });

  final Game game;
  final double iconSize;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [game.colorStart, game.colorEnd],
          ),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Positioned(
              right: -iconSize * 0.3,
              bottom: -iconSize * 0.3,
              child: Icon(
                game.icon,
                size: iconSize * 2.4,
                color: Colors.white.withValues(alpha: 0.12),
              ),
            ),
            Center(child: Icon(game.icon, size: iconSize, color: Colors.white)),
            // Local logo on top. If the file is missing we just show
            // the gradient + icon underneath.
            if (game.logoAsset != null)
              Image.asset(
                game.logoAsset!,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
          ],
        ),
      ),
    );
  }
}
