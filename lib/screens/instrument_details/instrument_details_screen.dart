import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/instrument_provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/instrument_card.dart';
import '../../widgets/network_image.dart';

class InstrumentDetailsScreen extends StatelessWidget {
  const InstrumentDetailsScreen({super.key, required this.instrumentId});

  final String instrumentId;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<InstrumentProvider>();
    final fav = context.watch<FavoritesProvider>();
    final instrument = provider.byId(instrumentId);

    if (instrument == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Instrument')),
        body: EmptyState(
          icon: Icons.music_off_rounded,
          title: 'Instrument not found',
          message: 'We could not find the instrument you were looking for.',
          actionLabel: 'Back to explore',
          onAction: () => context.go('/explore'),
        ),
      );
    }

    final isFav = fav.isFavorite(instrument.id);
    final related = provider.relatedTo(instrument);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 380,
            pinned: true,
            stretch: true,
            backgroundColor: AppColors.background,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: Colors.white.withOpacity(0.92),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_rounded, color: AppColors.textPrimary),
                  onPressed: () => context.pop(),
                  tooltip: 'Back',
                ),
              ),
            ),
            actions: [
              CircleAvatar(
                backgroundColor: Colors.white.withOpacity(0.92),
                child: IconButton(
                  icon: const Icon(Icons.share_rounded, color: AppColors.textPrimary),
                  tooltip: 'Share',
                  onPressed: () {
                    Share.share(
                      'Discover ${instrument.name} on Melvia — ${instrument.description}',
                      subject: '${instrument.name} | Melvia',
                    );
                  },
                ),
              ),
              const SizedBox(width: 8),
              CircleAvatar(
                backgroundColor: Colors.white.withOpacity(0.92),
                child: IconButton(
                  icon: Icon(
                    isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                    color: isFav ? AppColors.primary : AppColors.textPrimary,
                  ),
                  tooltip: isFav ? 'Remove from favorites' : 'Add to favorites',
                  onPressed: () async {
                    await fav.toggle(instrument.id);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).hideCurrentSnackBar();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(isFav ? 'Removed from favorites' : 'Saved to favorites'),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    }
                  },
                ),
              ),
              const SizedBox(width: 12),
            ],
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground, StretchMode.fadeTitle],
              background: Stack(
                fit: StackFit.expand,
                children: [
                  NetworkImageWithFallback(imageUrl: instrument.imageUrl, fit: BoxFit.cover),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.15),
                          Colors.transparent,
                          Colors.black.withOpacity(0.25),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _Pill(text: instrument.category.replaceAll(' Instruments', '')),
                      const SizedBox(width: 8),
                      _Pill(text: instrument.region, outlined: true),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(instrument.name, style: AppTextStyles.displayMedium.copyWith(fontSize: 40, height: 1.05)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.place_outlined, size: 18, color: AppColors.primary),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          instrument.originLabel,
                          style: AppTextStyles.titleSmall.copyWith(color: AppColors.primary),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text(instrument.description, style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textPrimary, height: 1.8)),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        await fav.toggle(instrument.id);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).hideCurrentSnackBar();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(isFav ? 'Removed from favorites' : 'Saved to your collection'),
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        }
                      },
                      icon: Icon(isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded),
                      label: Text(isFav ? 'SAVED TO FAVORITES' : 'ADD TO FAVORITES'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isFav ? const Color(0xFFF3E5DA) : AppColors.primary,
                        foregroundColor: isFav ? AppColors.primary : Colors.white,
                        elevation: 0,
                      ),
                    ),
                  ),
                  const SizedBox(height: 26),
                  const _InfoSection(title: 'Historical Background', icon: Icons.history_edu_rounded),
                  _InfoBody(text: instrument.history),
                  const _InfoSection(title: 'Cultural Significance', icon: Icons.public_rounded),
                  _InfoBody(text: instrument.culturalSignificance),
                  const _InfoSection(title: 'Materials Used', icon: Icons.handyman_outlined),
                  _InfoBody(text: instrument.materials),
                  const _InfoSection(title: 'How It Is Played', icon: Icons.music_note_rounded),
                  _InfoBody(text: instrument.playingMethod),
                  const _InfoSection(title: 'Classification', icon: Icons.category_outlined),
                  _InfoBody(text: instrument.classification),
                  const _InfoSection(title: 'Traditional Uses', icon: Icons.festival_outlined),
                  _InfoBody(text: instrument.traditionalUses),
                  const _InfoSection(title: 'Audio / Video Demonstration', icon: Icons.play_circle_outline_rounded),
                  _DemoCard(name: instrument.name),
                  if (related.isNotEmpty) ...[
                    const SizedBox(height: 26),
                    Row(
                      children: [
                        Expanded(
                          child: Text('Related Instruments', style: AppTextStyles.headlineMedium),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text('More sounds you may love', style: AppTextStyles.bodyMedium),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: 320,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: related.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 14),
                        itemBuilder: (context, index) {
                          final item = related[index];
                          return SizedBox(
                            width: 210,
                            child: InstrumentCard(
                              instrument: item,
                              compact: true,
                              onTap: () => context.push('/instrument/${item.id}'),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.text, this.outlined = false});
  final String text;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: outlined ? Colors.transparent : const Color(0xFFF3E8DD),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: outlined ? AppColors.border : const Color(0xFFE8D6C6)),
      ),
      child: Text(
        text.toUpperCase(),
        style: AppTextStyles.labelSmall.copyWith(color: AppColors.primary, letterSpacing: 0.9),
      ),
    );
  }
}

class _InfoSection extends StatelessWidget {
  const _InfoSection({required this.title, required this.icon});
  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 10),
      child: Row(
        children: [
          Icon(icon, color: AppColors.secondary, size: 20),
          const SizedBox(width: 10),
          Expanded(child: Text(title, style: AppTextStyles.headlineSmall.copyWith(fontSize: 24))),
        ],
      ),
    );
  }
}

class _InfoBody extends StatelessWidget {
  const _InfoBody({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(text, style: AppTextStyles.bodyMedium.copyWith(height: 1.85, color: AppColors.textMuted)),
    );
  }
}

class _DemoCard extends StatelessWidget {
  const _DemoCard({required this.name});
  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceWarm,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.08),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.headphones_rounded, color: AppColors.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Demonstration coming soon', style: AppTextStyles.titleMedium),
                const SizedBox(height: 6),
                Text(
                  'An audio/video demonstration for the $name will be added in a future update. In the meantime, explore its story and cultural context above.',
                  style: AppTextStyles.bodySmall.copyWith(height: 1.7),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

