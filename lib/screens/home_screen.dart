import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../models/game.dart';
import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import '../providers/navigation_provider.dart';
import '../widgets/brand_logo.dart';
import '../widgets/category_pill.dart';
import '../widgets/game_card.dart';
import '../widgets/game_thumbnail.dart';
import '../widgets/section_header.dart';
import 'game_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openDetails(Game game) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => GameDetailsScreen(game: game)),
    );
  }

  /// Search: save the text in GameProvider, then jump to the Games tab.
  void _search(String text) {
    final games = context.read<GameProvider>();
    games.clearFilters();
    games.setQuery(text);
    context.read<NavigationProvider>().setIndex(1);
  }

  void _openCategory(String category) {
    final games = context.read<GameProvider>();
    games.clearFilters();
    games.setCategory(category);
    context.read<NavigationProvider>().setIndex(1);
  }

  void _showAllGames() {
    context.read<GameProvider>().clearFilters();
    context.read<NavigationProvider>().setIndex(1);
  }

  /// "Top Up" button: pick a game from a bottom sheet.
  void _openTopUpPicker() {
    final games = context.read<GameProvider>().allGames;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Choose a game to top up',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (final game in games)
                      ListTile(
                        leading: SizedBox(
                          width: 44,
                          height: 44,
                          child: GameThumbnail(
                            game: game,
                            iconSize: 22,
                            borderRadius: 10,
                          ),
                        ),
                        title: Text(
                          game.name,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          game.currencyName,
                          style:
                              const TextStyle(color: AppColors.textSecondary),
                        ),
                        trailing: const Icon(
                          Icons.chevron_right,
                          color: AppColors.textSecondary,
                        ),
                        onTap: () {
                          Navigator.of(sheetContext).pop();
                          _openDetails(game);
                        },
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final gameProvider = context.watch<GameProvider>();
    final userName = context.watch<AuthProvider>().currentUser?.name;
    final firstName = (userName ?? 'Gamer').split(' ').first;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          const BrandLogo(),
          const SizedBox(height: 24),
          Text(
            'Welcome, $firstName',
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          const Text(
            'Top up your favourite games in a few taps.',
            style: TextStyle(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _searchController,
            textInputAction: TextInputAction.search,
            onSubmitted: _search,
            decoration: InputDecoration(
              hintText: 'Search games',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                icon: const Icon(Icons.arrow_forward),
                onPressed: () => _search(_searchController.text),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _QuickAction(
                  label: 'Top Up',
                  icon: Icons.bolt,
                  filled: true,
                  onTap: _openTopUpPicker,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _QuickAction(
                  label: 'Games',
                  icon: Icons.sports_esports,
                  filled: false,
                  onTap: _showAllGames,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _PromoBanner(onPressed: _showAllGames),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Categories'),
          const SizedBox(height: 8),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: gameProvider.categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final category = gameProvider.categories[i];
                return CategoryPill(
                  label: category,
                  onTap: () => _openCategory(category),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          SectionHeader(
            title: 'Popular Games',
            actionLabel: 'See all',
            onAction: _showAllGames,
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 200,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: gameProvider.popularGames.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (_, i) {
                final game = gameProvider.popularGames[i];
                return SizedBox(
                  width: 150,
                  child: GameCard(game: game, onTap: () => _openDetails(game)),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.label,
    required this.icon,
    required this.filled,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool filled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color fg = filled ? AppColors.onAccent : AppColors.neonGreen;
    return Material(
      color: filled ? AppColors.neonGreen : AppColors.card,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: filled ? AppColors.neonGreen : AppColors.border,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 54,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: fg),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: fg,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PromoBanner extends StatelessWidget {
  const _PromoBanner({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F3D2A), Color(0xFF0B3A44)],
        ),
        border: Border.all(color: AppColors.neonGreen.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'DEMO PROMO',
                  style: TextStyle(
                    color: AppColors.cyan,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Level up your game',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Pick a game, choose a package and place a demo order.',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 14),
                FilledButton(
                  onPressed: onPressed,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.neonGreen,
                    foregroundColor: AppColors.onAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Browse games',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          const Icon(Icons.rocket_launch, size: 64, color: AppColors.neonGreen),
        ],
      ),
    );
  }
}
