import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/game_provider.dart';
import '../widgets/category_pill.dart';
import '../widgets/empty_state.dart';
import '../widgets/game_card.dart';
import 'game_details_screen.dart';

class GamesScreen extends StatefulWidget {
  const GamesScreen({super.key});

  @override
  State<GamesScreen> createState() => _GamesScreenState();
}

class _GamesScreenState extends State<GamesScreen> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    // Start with whatever the user already searched for on the Home screen.
    _controller = TextEditingController(
      text: context.read<GameProvider>().query,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GameProvider>();
    final games = provider.filteredGames;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 12, 20, 12),
            child: Text(
              'Games',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: _controller,
              onChanged: provider.setQuery,
              decoration: InputDecoration(
                hintText: 'Search games',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _controller.text.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          _controller.clear();
                          provider.setQuery('');
                        },
                      ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 40,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: provider.categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final category = provider.categories[i];
                return CategoryPill(
                  label: category,
                  selected: provider.category == category,
                  onTap: () => provider.setCategory(category),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: games.isEmpty
                ? EmptyState(
                    icon: Icons.search_off,
                    title: 'No games found',
                    message: 'Try a different name or category.',
                    actionLabel: 'Clear filters',
                    onAction: () {
                      _controller.clear();
                      provider.clearFilters();
                    },
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.8,
                    ),
                    itemCount: games.length,
                    itemBuilder: (_, i) {
                      final game = games[i];
                      return GameCard(
                        game: game,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => GameDetailsScreen(game: game),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
