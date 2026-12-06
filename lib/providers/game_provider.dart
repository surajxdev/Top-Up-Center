import 'package:flutter/foundation.dart';

import '../data/sample_data.dart';
import '../models/game.dart';

/// Holds the game list plus the current search text and category filter.
class GameProvider extends ChangeNotifier {
  final List<Game> _allGames = SampleData.games;
  String _query = '';
  String _category = 'All';

  String get query => _query;
  String get category => _category;
  List<String> get categories => SampleData.categories;
  List<Game> get allGames => _allGames;

  List<Game> get popularGames =>
      _allGames.where((game) => game.popular).toList();

  List<Game> get filteredGames {
    final q = _query.trim().toLowerCase();
    return _allGames.where((game) {
      final matchesCategory = _category == 'All' || game.category == _category;
      final matchesQuery = q.isEmpty || game.name.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void setCategory(String value) {
    _category = value;
    notifyListeners();
  }

  void clearFilters() {
    _query = '';
    _category = 'All';
    notifyListeners();
  }
}
