import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../data/instrument_data.dart';
import '../../providers/favorites_provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/instrument_card.dart';
import '../../widgets/network_image.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final month = InstrumentData.getById('veena') ?? InstrumentData.instruments.first;
    final fav = context.watch<FavoritesProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Discover')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Text('Stories behind the sound', style: AppTextStyles.displayMedium.copyWith(fontSize: 38)),
          const SizedBox(height: 8),
          Text(
            'Explore cultural notes, heritage facts, and musical traditions from around the world.',
            style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 24),

          _SectionLabel('FEATURED INSTRUMENT OF THE MONTH'),
          const SizedBox(height: 12),
          _FeaturedMonthCard(
            name: month.name,
            origin: month.originLabel,
            description: month.description,
            imageUrl: month.imageUrl,
            isFavorite: fav.isFavorite(month.id),
            onOpen: () => context.push('/instrument/${month.id}'),
            onFavorite: () => fav.toggle(month.id),
          ),

          const SizedBox(height: 28),
          _SectionLabel('TRADITIONAL MUSIC CULTURES'),
          const SizedBox(height: 12),
          ..._cultureStories.map((s) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _CultureCard(story: s),
              )),

          const SizedBox(height: 14),
          _SectionLabel('DID YOU KNOW?'),
          const SizedBox(height: 12),
          ..._facts.map((f) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _FactCard(fact: f),
              )),

          const SizedBox(height: 14),
          _SectionLabel('EDUCATIONAL ARTICLES'),
          const SizedBox(height: 12),
          ..._articles.map((a) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _ArticleCard(article: a),
              )),

          const SizedBox(height: 10),
          Text('Explore more instruments', style: AppTextStyles.headlineMedium),
          const SizedBox(height: 12),
          SizedBox(
            height: 320,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: InstrumentData.popular.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                final item = InstrumentData.popular[index];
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
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);
  final String text;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTextStyles.labelMedium.copyWith(color: AppColors.primary, letterSpacing: 1.6),
    );
  }
}

class _FeaturedMonthCard extends StatelessWidget {
  const _FeaturedMonthCard({
    required this.name,
    required this.origin,
    required this.description,
    required this.imageUrl,
    required this.isFavorite,
    required this.onOpen,
    required this.onFavorite,
  });
  final String name;
  final String origin;
  final String description;
  final String imageUrl;
  final bool isFavorite;
  final VoidCallback onOpen;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderLight),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              NetworkImageWithFallback(imageUrl: imageUrl, aspectRatio: 1.25, fit: BoxFit.cover),
              Positioned(
                top: 14,
                left: 14,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(30)),
                  child: Text('THIS MONTH', style: AppTextStyles.labelSmall.copyWith(color: AppColors.textPrimary)),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: AppTextStyles.displayMedium.copyWith(fontSize: 34)),
                const SizedBox(height: 4),
                Text(origin, style: AppTextStyles.titleSmall.copyWith(color: AppColors.primary)),
                const SizedBox(height: 10),
                Text(description, style: AppTextStyles.bodyMedium.copyWith(height: 1.8)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: onOpen,
                        child: const Text('READ THE STORY'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    OutlinedButton(
                      onPressed: onFavorite,
                      style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(14)),
                      child: Icon(isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CultureCard extends StatelessWidget {
  const _CultureCard({required this.story});
  final _Story story;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NetworkImageWithFallback(imageUrl: story.imageUrl, aspectRatio: 1.8, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(story.region.toUpperCase(), style: AppTextStyles.labelSmall.copyWith(color: AppColors.secondary, letterSpacing: 1.3)),
                const SizedBox(height: 6),
                Text(story.title, style: AppTextStyles.headlineSmall.copyWith(fontSize: 24)),
                const SizedBox(height: 8),
                Text(story.body, style: AppTextStyles.bodyMedium.copyWith(height: 1.75)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FactCard extends StatelessWidget {
  const _FactCard({required this.fact});
  final _Fact fact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceWarm,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(fact.icon, color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(fact.title, style: AppTextStyles.titleMedium),
                const SizedBox(height: 4),
                Text(fact.body, style: AppTextStyles.bodySmall.copyWith(height: 1.7)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ArticleCard extends StatelessWidget {
  const _ArticleCard({required this.article});
  final _Article article;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(article.tag.toUpperCase(), style: AppTextStyles.labelSmall.copyWith(color: AppColors.secondary, letterSpacing: 1.2)),
          const SizedBox(height: 8),
          Text(article.title, style: AppTextStyles.headlineSmall.copyWith(fontSize: 24)),
          const SizedBox(height: 8),
          Text(article.body, style: AppTextStyles.bodyMedium.copyWith(height: 1.8)),
        ],
      ),
    );
  }
}

class _Story {
  final String region;
  final String title;
  final String body;
  final String imageUrl;
  const _Story(this.region, this.title, this.body, this.imageUrl);
}

class _Fact {
  final IconData icon;
  final String title;
  final String body;
  const _Fact(this.icon, this.title, this.body);
}

class _Article {
  final String tag;
  final String title;
  final String body;
  const _Article(this.tag, this.title, this.body);
}

const _cultureStories = [
  _Story(
    'South Asia',
    'Raga, tala, and living tradition',
    'Across South Asia, classical and folk music are woven into daily life and devotion. Instruments like the sitar, veena, tabla, and bansuri carry centuries of repertoire, while regional forms keep local stories alive through sound.',
    'https://images.unsplash.com/photo-1524492412937-b28074a5d7da?auto=format&fit=crop&w=1200&q=80',
  ),
  _Story(
    'West Africa',
    'The griot and the spoken string',
    'In Mandé traditions, the kora accompanies griots (jalis) who preserve genealogy, history, and praise songs. Music becomes a living archive, passed from one generation to the next.',
    'https://images.unsplash.com/photo-1516026672322-bc52d61a55d5?auto=format&fit=crop&w=1200&q=80',
  ),
  _Story(
    'East Asia',
    'Theatre, poetry, and timbre',
    'From the Japanese shamisen in kabuki and bunraku to the Chinese erhu in opera and orchestra, East Asian instruments often bridge storytelling and refined musical expression.',
    'https://images.unsplash.com/photo-1528164344705-47542687000d?auto=format&fit=crop&w=1200&q=80',
  ),
];

const _facts = [
  _Fact(Icons.graphic_eq_rounded, 'A drum that can sing', 'The tabla\'s bayan (bass drum) can be tuned with palm pressure, allowing the player to bend pitch and make the rhythm feel melodic.'),
  _Fact(Icons.air_rounded, 'One breath, endless sound', 'Didgeridoo players often use circular breathing, a technique that sustains a continuous drone while the musician breathes in through the nose.'),
  _Fact(Icons.music_note_rounded, 'Two strings, many emotions', 'The erhu has only two strings, yet its expressive slides and vibrato allow it to evoke a wide range of human feeling, often compared to the voice.'),
  _Fact(Icons.celebration_rounded, 'A sound of celebration', 'In many parts of North India, the bright tone of the shehnai is traditionally associated with auspicious occasions such as weddings.'),
];

const _articles = [
  _Article('Heritage', 'Why traditional instruments matter', 'Traditional instruments are more than tools for music. They hold knowledge about materials, landscapes, rituals, and community life. Preserving them helps preserve the stories and identities of the people who created them.'),
  _Article('Craft', 'The art of making an instrument', 'From seasoned jackwood and bamboo to gourd resonators and hand-stretched skins, instrument making is a craft shaped by place. Each maker\'s choices influence the sound, feel, and character of the instrument.'),
  _Article('Learning', 'Listening across cultures', 'Exploring instruments from different regions invites us to listen with curiosity. Understanding context—how an instrument is played, when it is heard, and what it means—deepens appreciation beyond the sound alone.'),
];
