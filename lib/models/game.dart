import 'package:flutter/material.dart';

import 'top_up_package.dart';

/// A game that users can top up.
/// Thumbnails are drawn with a gradient + icon (no copyrighted artwork).
class Game {
  const Game({
    required this.id,
    required this.name,
    required this.category,
    required this.currencyName,
    required this.description,
    required this.icon,
    required this.colorStart,
    required this.colorEnd,
    required this.packages,
    this.requiresServer = false,
    this.popular = false,
    this.idHint = 'Enter your Player ID',
    this.logoAsset,
  });

  final String id;
  final String name;
  final String category;
  final String currencyName; // e.g. "Diamonds", "UC"
  final String description;
  final IconData icon;
  final Color colorStart;
  final Color colorEnd;
  final List<TopUpPackage> packages;
  final bool requiresServer; // some games need a Server/Zone ID too
  final bool popular;
  final String idHint;

  /// Optional local logo image, e.g. 'assets/games/free_fire.png'.
  /// If the file is missing, the gradient + icon is shown instead.
  final String? logoAsset;
}
