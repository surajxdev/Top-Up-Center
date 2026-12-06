import 'package:flutter/foundation.dart';

import '../models/game.dart';
import '../models/top_up_order.dart';
import '../models/top_up_package.dart';

/// Keeps DEMO orders in memory. They disappear when the app restarts.
class OrderProvider extends ChangeNotifier {
  final List<TopUpOrder> _orders = [];

  List<TopUpOrder> get orders => List.unmodifiable(_orders);

  TopUpOrder placeOrder({
    required Game game,
    required TopUpPackage package,
    required String playerId,
    String? serverId,
  }) {
    final stamp = DateTime.now().millisecondsSinceEpoch.toString();
    final order = TopUpOrder(
      reference: 'TUC-${stamp.substring(stamp.length - 6)}',
      game: game,
      package: package,
      playerId: playerId,
      serverId: serverId,
      createdAt: DateTime.now(),
    );
    _orders.insert(0, order); // newest first
    notifyListeners();
    return order;
  }

  void clear() {
    _orders.clear();
    notifyListeners();
  }
}
