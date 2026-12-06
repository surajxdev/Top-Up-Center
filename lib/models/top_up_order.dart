import 'game.dart';
import 'top_up_package.dart';

/// A DEMO order held in memory only. Nothing is sent to a server.
class TopUpOrder {
  const TopUpOrder({
    required this.reference,
    required this.game,
    required this.package,
    required this.playerId,
    required this.createdAt,
    this.serverId,
  });

  final String reference;
  final Game game;
  final TopUpPackage package;
  final String playerId;
  final String? serverId;
  final DateTime createdAt;

  String get status => 'Demo order - not paid';
}
