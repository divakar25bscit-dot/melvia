import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../data/instrument_data.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/instrument_provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/instrument_card.dart';
import '../../widgets/network_image.dart';
import '../../widgets/section_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<InstrumentProvider>();
    final featured = provider.featured;
    final popular = provider.popular;
    final categories = _homeCategories;
    final regions = _homeRegions;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: AppColors.background,
            pinned: false,
            floating: true,
            elevation: 0,
            titleSpacing: 20,
            title: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.secondary.withOpacity(0.7)),
                  ),
                  child: const Icon(Icons.library_music_outlined, size: 18, color: AppColors.primary),
                ),
                const SizedBox(width: 10),
                Text('Melvia', style: AppTextStyles.headlineMedium.copyWith(fontSize: 30)),
              ],
            ),
            actions: [
              IconButton(
                tooltip: 'Explore',
                onPressed: () => context.go('/explore'),
                icon: const Icon(Icons.search_rounded, color: AppColors.textPrimary),
              ),
              const SizedBox(width: 6),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'GOOD DAY, EXPLORER',
                    style: AppTextStyles.labelMedium.copyWith(color: AppColors.secondary, letterSpacing: 1.8),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Discover the soul of sound',
                    style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 18),
                  _SearchBar(
                    onTap: () => context.go('/explore'),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
              child: _HeroBanner(onExplore: () => context.go('/explore')),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
              child: SectionHeader(
                title: 'Featured',
                italicWord: 'Instruments',
                subtitle: 'Handpicked treasures from our cultural collection.',
                actionLabel: 'See all',
                onAction: () => context.go('/explore'),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 320,
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                scrollDirection: Axis.horizontal,
                itemCount: featured.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (context, index) {
                  final item = featured[index];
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
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 30, 20, 0),
              child: SectionHeader(
                title: 'Popular',
                italicWord: 'Instruments',
                subtitle: 'Loved by curious listeners and learners.',
                actionLabel: 'Explore',
                onAction: () => context.go('/explore'),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 320,
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                scrollDirection: Axis.horizontal,
                itemCount: popular.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (context, index) {
                  final item = popular[index];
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
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 30, 20, 0),
              child: SectionHeader(
                title: 'Browse by',
                italicWord: 'Category',
                subtitle: 'Find instruments by the way they create sound.',
                actionLabel: 'All',
                onAction: () => context.push('/categories'),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 170,
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (context, index) {
                  final cat = categories[index];
                  return _CategoryTile(
                    title: cat.title,
                    imageUrl: cat.imageUrl,
                    count: InstrumentData.byCategory(cat.title).length,
                    onTap: () => context.go(Uri(path: '/explore', queryParameters: {'category': cat.title}).toString()),
                  );
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 30, 20, 0),
              child: SectionHeader(
                title: 'Explore by',
                italicWord: 'Region',
                subtitle: 'Travel the world through sound and tradition.',
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 150,
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                scrollDirection: Axis.horizontal,
                itemCount: regions.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final r = regions[index];
                  return _RegionTile(
                    name: r.name,
                    imageUrl: r.imageUrl,
                    onTap: () => context.go(Uri(path: '/explore', queryParameters: {'region': r.name}).toString()),
                  );
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 30, 20, 28),
              child: const _DailyFactCard(),
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            const Icon(Icons.search_rounded, color: AppColors.textSecondary),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Search instruments, origins, traditions...',
                style: AppTextStyles.bodyMedium.copyWith(color: const Color(0xFF9A948D)),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.tune_rounded, size: 18, color: AppColors.primary),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({required this.onExplore});
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        children: [
          const SizedBox(
            height: 360,
            width: double.infinity,
            child: NetworkImageWithFallback(
              imageUrl:
                  'https://images.unsplash.com/photo-1511379938547-c1f69419868d?auto=format&fit=crop&w=1400&q=80',
              fit: BoxFit.cover,
            ),
          ),
          Container(
            height: 360,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.15),
                  Colors.black.withOpacity(0.35),
                  const Color(0xFF2A1E1C).withOpacity(0.92),
                ],
              ),
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.white.withOpacity(0.2)),
                    ),
                    child: Text(
                      'THE WORLD\'S MUSICAL HERITAGE',
                      style: AppTextStyles.labelSmall.copyWith(
                        color: const Color(0xFFF0E4C8),
                        letterSpacing: 1.4,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Discover the\nMusic of Our\nHeritage.',
                    style: AppTextStyles.displayLarge.copyWith(
                      color: AppColors.background,
                      height: 1.02,
                      fontSize: 42,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Explore the stories behind traditional musical instruments from cultures around the world.',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: const Color(0xFFE8DDD0),
                      height: 1.7,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: onExplore,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      foregroundColor: AppColors.textPrimary,
                      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('EXPLORE NOW'),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward_rounded, size: 18),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.title, required this.imageUrl, required this.count, required this.onTap});
  final String title;
  final String imageUrl;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: SizedBox(
          width: 190,
          child: Stack(
            fit: StackFit.expand,
            children: [
              NetworkImageWithFallback(imageUrl: imageUrl, fit: BoxFit.cover),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black.withOpacity(0.05), Colors.black.withOpacity(0.68)],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      '$count instruments'.toUpperCase(),
                      style: AppTextStyles.labelSmall.copyWith(color: const Color(0xFFE9D9AE), letterSpacing: 1.0),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      title,
                      style: AppTextStyles.headlineSmall.copyWith(color: Colors.white, fontSize: 24, height: 1.1),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RegionTile extends StatelessWidget {
  const _RegionTile({required this.name, required this.imageUrl, required this.onTap});
  final String name;
  final String imageUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          width: 150,
          child: Stack(
            fit: StackFit.expand,
            children: [
              NetworkImageWithFallback(imageUrl: imageUrl, fit: BoxFit.cover),
              Container(color: Colors.black.withOpacity(0.35)),
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    name,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.titleLarge.copyWith(color: Colors.white, fontFamily: AppTextStyles.headlineSmall.fontFamily, fontSize: 24),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DailyFactCard extends StatelessWidget {
  const _DailyFactCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.auto_awesome_rounded, color: AppColors.secondarySoft),
              ),
              const SizedBox(width: 12),
              Text(
                'DAILY CULTURAL FACT',
                style: AppTextStyles.labelMedium.copyWith(color: const Color(0xFFE9D9AE), letterSpacing: 1.6),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'The tabla speaks in rhythm',
            style: AppTextStyles.headlineMedium.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 10),
          Text(
            'The tabla is known for a rich vocabulary of named strokes. Skilled players combine them into rhythmic phrases that can feel like a conversation, making the instrument both a timekeeper and a storyteller.',
            style: AppTextStyles.bodyMedium.copyWith(color: const Color(0xFFEBDDD0), height: 1.8),
          ),
          const SizedBox(height: 16),
          TextButton(
            onPressed: () => context.go('/discover'),
            style: TextButton.styleFrom(foregroundColor: AppColors.secondarySoft, padding: EdgeInsets.zero),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [Text('Read more stories'), SizedBox(width: 6), Icon(Icons.arrow_forward_rounded, size: 16)],
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeCategory {
  final String title;
  final String imageUrl;
  const _HomeCategory(this.title, this.imageUrl);
}

class _HomeRegion {
  final String name;
  final String imageUrl;
  const _HomeRegion(this.name, this.imageUrl);
}

const List<_HomeCategory> _homeCategories = [
  _HomeCategory('String Instruments', 'https://images.unsplash.com/photo-1510915361894-db8b60106cb1?auto=format&fit=crop&w=900&q=80'),
  _HomeCategory('Wind Instruments', 'https://images.unsplash.com/photo-1621368286550-f54551f39b91?auto=format&fit=crop&w=900&q=80'),
  _HomeCategory('Percussion Instruments', 'https://images.unsplash.com/photo-1519892300165-cb5542fb47c7?auto=format&fit=crop&w=900&q=80'),
  _HomeCategory('Folk Instruments', 'https://images.unsplash.com/photo-1533174072545-7a4b6ad7a6c3?auto=format&fit=crop&w=900&q=80'),
  _HomeCategory('Classical Instruments', 'https://images.unsplash.com/photo-1465821185615-20b3c2fbf41b?auto=format&fit=crop&w=900&q=80'),
];

const List<_HomeRegion> _homeRegions = [
  _HomeRegion('South Asia', 'https://images.unsplash.com/photo-1524492412937-b28074a5d7da?auto=format&fit=crop&w=900&q=80'),
  _HomeRegion('East Asia', 'https://images.unsplash.com/photo-1528164344705-47542687000d?auto=format&fit=crop&w=900&q=80'),
  _HomeRegion('West Africa', 'https://images.unsplash.com/photo-1516026672322-bc52d61a55d5?auto=format&fit=crop&w=900&q=80'),
  _HomeRegion('Europe', 'https://images.unsplash.com/photo-1467269204594-9661b134dd2b?auto=format&fit=crop&w=900&q=80'),
  _HomeRegion('Oceania', 'https://images.unsplash.com/photo-1523482580672-f109ba8cb9be?auto=format&fit=crop&w=900&q=80'),
];


