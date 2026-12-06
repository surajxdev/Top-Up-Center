import 'package:flutter/material.dart';

import '../models/game.dart';
import '../models/top_up_package.dart';

/// Local SAMPLE data so the app works without a backend.
/// Game names are used only as labels; prices and amounts are made-up
/// demo values, not real store prices.
class SampleData {
  static const List<String> categories = [
    'All',
    'Battle Royale',
    'MOBA',
    'FPS',
    'RPG',
  ];

  static const List<Game> games = [
    Game(
      id: 'free-fire',
      logoAsset: 'assets/games/free_fire.jpg',
      name: 'Free Fire',
      category: 'Battle Royale',
      currencyName: 'Diamonds',
      description:
          'Fast 10-minute survival matches. Top up diamonds for skins, '
          'characters and the weekly pass.',
      icon: Icons.local_fire_department,
      colorStart: Color(0xFFFF7A18),
      colorEnd: Color(0xFFB3261E),
      popular: true,
      packages: [
        TopUpPackage(id: 'ff1', label: '100 Diamonds', priceNpr: 95),
        TopUpPackage(id: 'ff2', label: '310 Diamonds', priceNpr: 280),
        TopUpPackage(
            id: 'ff3', label: '520 Diamonds', priceNpr: 470, popular: true),
        TopUpPackage(id: 'ff4', label: '1,060 Diamonds', priceNpr: 930),
        TopUpPackage(id: 'ff5', label: '2,180 Diamonds', priceNpr: 1850),
        TopUpPackage(id: 'ff6', label: 'Weekly Pass', priceNpr: 199),
      ],
    ),
    Game(
      id: 'pubg-mobile',
      logoAsset: 'assets/games/pubg_mobile.jpg',
      name: 'PUBG Mobile',
      category: 'Battle Royale',
      currencyName: 'UC',
      description:
          'Large-scale battle royale. Top up UC for Royale Pass, outfits '
          'and weapon skins.',
      icon: Icons.my_location,
      colorStart: Color(0xFFF2B01E),
      colorEnd: Color(0xFF7A5A00),
      popular: true,
      packages: [
        TopUpPackage(id: 'pb1', label: '60 UC', priceNpr: 110),
        TopUpPackage(id: 'pb2', label: '325 UC', priceNpr: 560),
        TopUpPackage(id: 'pb3', label: '660 UC', priceNpr: 1090, popular: true),
        TopUpPackage(id: 'pb4', label: '1,800 UC', priceNpr: 2750),
        TopUpPackage(id: 'pb5', label: '3,850 UC', priceNpr: 5400),
        TopUpPackage(id: 'pb6', label: '8,100 UC', priceNpr: 10800),
      ],
    ),
    Game(
      id: 'mobile-legends',
      logoAsset: 'assets/games/mobile_legends.jpg',
      name: 'Mobile Legends',
      category: 'MOBA',
      currencyName: 'Diamonds',
      description:
          '5v5 mobile MOBA. Top up diamonds for heroes, skins and the '
          'starlight pass. Needs Player ID and Server ID.',
      icon: Icons.shield,
      colorStart: Color(0xFF3A7BFF),
      colorEnd: Color(0xFF1B2A6B),
      popular: true,
      requiresServer: true,
      idHint: 'Enter your User ID',
      packages: [
        TopUpPackage(id: 'ml1', label: '86 Diamonds', priceNpr: 140),
        TopUpPackage(id: 'ml2', label: '172 Diamonds', priceNpr: 275),
        TopUpPackage(
            id: 'ml3', label: '257 Diamonds', priceNpr: 410, popular: true),
        TopUpPackage(id: 'ml4', label: '514 Diamonds', priceNpr: 800),
        TopUpPackage(id: 'ml5', label: '1,049 Diamonds', priceNpr: 1600),
        TopUpPackage(id: 'ml6', label: 'Weekly Pass', priceNpr: 190),
      ],
    ),
    Game(
      id: 'cod-mobile',
      logoAsset: 'assets/games/cod_mobile.jpg',
      name: 'Call of Duty Mobile',
      category: 'FPS',
      currencyName: 'CP',
      description:
          'Console-style shooter on mobile. Top up CP for battle passes, '
          'crates and operator skins.',
      icon: Icons.military_tech,
      colorStart: Color(0xFF5B6770),
      colorEnd: Color(0xFF1C2329),
      popular: true,
      packages: [
        TopUpPackage(id: 'cd1', label: '80 CP', priceNpr: 120),
        TopUpPackage(id: 'cd2', label: '400 CP', priceNpr: 590),
        TopUpPackage(id: 'cd3', label: '800 CP', priceNpr: 1150, popular: true),
        TopUpPackage(id: 'cd4', label: '2,000 CP', priceNpr: 2850),
        TopUpPackage(id: 'cd5', label: '5,000 CP', priceNpr: 7000),
        TopUpPackage(id: 'cd6', label: 'Battle Pass', priceNpr: 1000),
      ],
    ),
    Game(
      id: 'genshin',
      logoAsset: 'assets/games/genshin_impact.jpg',
      name: 'Genshin Impact',
      category: 'RPG',
      currencyName: 'Crystals',
      description:
          'Open-world action RPG. Top up Genesis Crystals for wishes and '
          'the Welkin Moon. Needs Player ID and Server.',
      icon: Icons.auto_awesome,
      colorStart: Color(0xFF8E5CF7),
      colorEnd: Color(0xFF2E1A66),
      requiresServer: true,
      idHint: 'Enter your UID',
      packages: [
        TopUpPackage(id: 'gi1', label: '60 Crystals', priceNpr: 130),
        TopUpPackage(id: 'gi2', label: '330 Crystals', priceNpr: 680),
        TopUpPackage(
            id: 'gi3', label: '1,090 Crystals', priceNpr: 2150, popular: true),
        TopUpPackage(id: 'gi4', label: '2,240 Crystals', priceNpr: 4300),
        TopUpPackage(id: 'gi5', label: '3,880 Crystals', priceNpr: 7200),
        TopUpPackage(id: 'gi6', label: 'Welkin Moon', priceNpr: 650),
      ],
    ),
    Game(
      id: 'valorant',
      logoAsset: 'assets/games/valorant.jpg',
      name: 'Valorant',
      category: 'FPS',
      currencyName: 'VP',
      description:
          '5v5 tactical shooter. Top up Valorant Points for agents, '
          'skins and the battle pass.',
      icon: Icons.gps_fixed,
      colorStart: Color(0xFFFF4655),
      colorEnd: Color(0xFF3A0F16),
      packages: [
        TopUpPackage(id: 'va1', label: '475 VP', priceNpr: 560),
        TopUpPackage(id: 'va2', label: '1,000 VP', priceNpr: 1150),
        TopUpPackage(
            id: 'va3', label: '2,050 VP', priceNpr: 2300, popular: true),
        TopUpPackage(id: 'va4', label: '3,650 VP', priceNpr: 4000),
        TopUpPackage(id: 'va5', label: '5,350 VP', priceNpr: 5800),
        TopUpPackage(id: 'va6', label: '11,000 VP', priceNpr: 11500),
      ],
    ),
  ];
}
