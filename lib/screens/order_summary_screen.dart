import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../core/utils/format.dart';
import '../models/game.dart';
import '../models/top_up_package.dart';
import '../providers/order_provider.dart';
import '../services/notification_service.dart';
import '../widgets/game_thumbnail.dart';
import '../widgets/primary_button.dart';
import 'order_success_screen.dart';

class OrderSummaryScreen extends StatelessWidget {
  const OrderSummaryScreen({
    super.key,
    required this.game,
    required this.package,
    required this.playerId,
    this.serverId,
  });

  final Game game;
  final TopUpPackage package;
  final String playerId;
  final String? serverId;

  void _placeOrder(BuildContext context) {
    final order = context.read<OrderProvider>().placeOrder(
          game: game,
          package: package,
          playerId: playerId,
          serverId: serverId,
        );

    // Local notification (shown by the app itself, not a server push).
    NotificationService.instance.show(
      title: 'Demo order placed',
      body: '${order.reference}: ${game.name} - ${package.label}. '
          'Demo only, no payment taken.',
    );

    // Go to the success screen and remove the form screens behind it.
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => OrderSuccessScreen(order: order)),
      (route) => route.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order summary')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 56,
                        height: 56,
                        child: GameThumbnail(
                          game: game,
                          iconSize: 28,
                          borderRadius: 14,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              game.name,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              game.currencyName,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 28, color: AppColors.border),
                  _SummaryRow(label: 'Package', value: package.label),
                  _SummaryRow(label: 'Player ID', value: playerId),
                  if (serverId != null)
                    _SummaryRow(label: 'Server ID', value: serverId!),
                  const Divider(height: 28, color: AppColors.border),
                  _SummaryRow(
                    label: 'Total',
                    value: formatNpr(package.priceNpr),
                    highlight: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.cyan.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.cyan.withValues(alpha: 0.6)),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.science_outlined, color: AppColors.cyan),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'DEMO CHECKOUT - no real payment is taken, and nothing '
                      'will be delivered to your game account. This is a '
                      'simulated order for demonstration only.',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 13,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'Place demo order',
              icon: Icons.check_circle_outline,
              onPressed: () => _placeOrder(context),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.textPrimary,
                  side: const BorderSide(color: AppColors.border),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text('Edit details'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: highlight ? AppColors.textPrimary : AppColors.textSecondary,
              fontWeight: highlight ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: highlight ? 18 : 15,
              fontWeight: FontWeight.w800,
              color: highlight ? AppColors.neonGreen : AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
