import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/theme/app_colors.dart';
import '../models/game.dart';
import '../models/top_up_package.dart';
import '../widgets/game_thumbnail.dart';
import '../widgets/package_tile.dart';
import '../widgets/primary_button.dart';
import 'order_summary_screen.dart';

class GameDetailsScreen extends StatefulWidget {
  const GameDetailsScreen({super.key, required this.game});

  final Game game;

  @override
  State<GameDetailsScreen> createState() => _GameDetailsScreenState();
}

class _GameDetailsScreenState extends State<GameDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _playerIdController = TextEditingController();
  final _serverController = TextEditingController();

  TopUpPackage? _selectedPackage;
  bool _showPackageError = false;

  @override
  void dispose() {
    _playerIdController.dispose();
    _serverController.dispose();
    super.dispose();
  }

  void _reviewOrder() {
    final formValid = _formKey.currentState!.validate();
    final packageChosen = _selectedPackage != null;
    setState(() => _showPackageError = !packageChosen);
    if (!formValid || !packageChosen) return;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => OrderSummaryScreen(
          game: widget.game,
          package: _selectedPackage!,
          playerId: _playerIdController.text.trim(),
          serverId: widget.game.requiresServer
              ? _serverController.text.trim()
              : null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final game = widget.game;

    return Scaffold(
      appBar: AppBar(title: Text(game.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 170,
              width: double.infinity,
              child: GameThumbnail(game: game, iconSize: 64, borderRadius: 20),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: [
                _InfoChip(label: game.category, color: AppColors.cyan),
                _InfoChip(label: game.currencyName, color: AppColors.neonGreen),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              game.description,
              style: const TextStyle(
                color: AppColors.textSecondary,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Select package',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: game.packages.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 2.1,
              ),
              itemBuilder: (_, i) {
                final package = game.packages[i];
                return PackageTile(
                  package: package,
                  selected: _selectedPackage?.id == package.id,
                  onTap: () => setState(() {
                    _selectedPackage = package;
                    _showPackageError = false;
                  }),
                );
              },
            ),
            if (_showPackageError)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text(
                  'Please select a package.',
                  style: TextStyle(color: AppColors.error, fontSize: 13),
                ),
              ),
            const SizedBox(height: 24),
            const Text(
              'Player details',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                children: [
                  TextFormField(
                    controller: _playerIdController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(12),
                    ],
                    decoration: InputDecoration(
                      labelText: 'Player ID',
                      hintText: game.idHint,
                      prefixIcon: const Icon(Icons.person_outline),
                    ),
                    validator: (value) {
                      final text = (value ?? '').trim();
                      if (text.isEmpty) return 'Player ID is required.';
                      if (text.length < 6) {
                        return 'Player ID must be at least 6 digits.';
                      }
                      return null;
                    },
                  ),
                  if (game.requiresServer) ...[
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _serverController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(6),
                      ],
                      decoration: const InputDecoration(
                        labelText: 'Server / Zone ID',
                        hintText: 'Enter your Server ID',
                        prefixIcon: Icon(Icons.dns_outlined),
                      ),
                      validator: (value) {
                        if ((value ?? '').trim().isEmpty) {
                          return 'Server ID is required for this game.';
                        }
                        return null;
                      },
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.cyan.withValues(alpha: 0.5)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: AppColors.cyan, size: 20),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Double-check your ID. A wrong ID means a wrong delivery.',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'Review order',
              icon: Icons.receipt_long,
              onPressed: _reviewOrder,
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
