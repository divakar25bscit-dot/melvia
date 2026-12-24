import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/instrument_provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/instrument_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fav = context.watch<FavoritesProvider>();
    final instruments = context.watch<InstrumentProvider>().all;
    final saved = fav.resolve(instruments);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Collection'),
        actions: [
          if (saved.isNotEmpty)
            TextButton(
              onPressed: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Clear collection?'),
                    content: const Text('This will remove all saved instruments from your favorites on this device.'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
                      TextButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: const Text('Clear all', style: TextStyle(color: AppColors.primary)),
                      ),
                    ],
                  ),
                );
                if (confirm == true) {
                  await fav.clear();
                }
              },
              child: const Text('Clear'),
            ),
          const SizedBox(width: 4),
        ],
      ),
      body: saved.isEmpty
          ? EmptyState(
              icon: Icons.favorite_border_rounded,
              title: 'No favorites yet',
              message:
                  'Save instruments you love to build your personal heritage collection. Your favorites stay on this device.',
              actionLabel: 'Explore instruments',
              onAction: () => context.go('/explore'),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
                  child: Text(
                    '${saved.length} saved ${saved.length == 1 ? 'instrument' : 'instruments'}',
                    style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
                  ),
                ),
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: 0.62,
                    ),
                    itemCount: saved.length,
                    itemBuilder: (context, index) {
                      final item = saved[index];
                      return InstrumentCard(
                        instrument: item,
                        compact: true,
                        onTap: () => context.push('/instrument/${item.id}'),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
