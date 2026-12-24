import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/instrument_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/network_image.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      _Cat('String Instruments', 'Plucked and bowed voices that carry melody across generations.', 'https://images.unsplash.com/photo-1510915361894-db8b60106cb1?auto=format&fit=crop&w=1200&q=80', Icons.music_note_rounded),
      _Cat('Wind Instruments', 'Breath-given instruments shaped by air, craft, and tradition.', 'https://images.unsplash.com/photo-1621368286550-f54551f39b91?auto=format&fit=crop&w=1200&q=80', Icons.air_rounded),
      _Cat('Percussion Instruments', 'The heartbeat of ceremony, dance, and communal celebration.', 'https://images.unsplash.com/photo-1519892300165-cb5542fb47c7?auto=format&fit=crop&w=1200&q=80', Icons.album_rounded),
      _Cat('Folk Instruments', 'Instruments rooted in everyday life, story, and local identity.', 'https://images.unsplash.com/photo-1533174072545-7a4b6ad7a6c3?auto=format&fit=crop&w=1200&q=80', Icons.diversity_3_rounded),
      _Cat('Classical Instruments', 'Instruments central to classical traditions and refined art forms.', 'https://images.unsplash.com/photo-1465821185615-20b3c2fbf41b?auto=format&fit=crop&w=1200&q=80', Icons.auto_awesome_rounded),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Categories')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Text(
            'Explore by instrument family',
            style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 18),
          ...categories.map((c) {
            final count = InstrumentData.byCategory(c.name).length;
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: _CategoryCard(
                name: c.name,
                description: c.description,
                imageUrl: c.imageUrl,
                icon: c.icon,
                count: count,
                onTap: () => context.go(Uri(path: '/explore', queryParameters: {'category': c.name}).toString()),
              ),
            );
          }),
          Container(
            margin: const EdgeInsets.only(top: 6),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.surfaceWarm,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info_outline_rounded, color: AppColors.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Some instruments cross categories or hold unique local classifications. Melvia uses familiar groupings to make exploration easy while respecting this diversity.',
                    style: AppTextStyles.bodySmall.copyWith(height: 1.75),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.icon,
    required this.count,
    required this.onTap,
  });

  final String name;
  final String description;
  final String imageUrl;
  final IconData icon;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        height: 170,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              NetworkImageWithFallback(imageUrl: imageUrl, fit: BoxFit.cover),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      Colors.black.withOpacity(0.72),
                      Colors.black.withOpacity(0.30),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.14),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white.withOpacity(0.18)),
                      ),
                      child: Icon(icon, color: const Color(0xFFF0D9A4), size: 22),
                    ),
                    const Spacer(),
                    Text(
                      '$count ${count == 1 ? 'instrument' : 'instruments'}'.toUpperCase(),
                      style: AppTextStyles.labelSmall.copyWith(color: const Color(0xFFE9D9AE), letterSpacing: 1.2),
                    ),
                    const SizedBox(height: 6),
                    Text(name, style: AppTextStyles.headlineMedium.copyWith(color: Colors.white, fontSize: 30)),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodySmall.copyWith(color: const Color(0xFFECE2D4), height: 1.6),
                    ),
                  ],
                ),
              ),
              const Positioned(
                right: 16,
                top: 16,
                child: Icon(Icons.arrow_forward_rounded, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Cat {
  final String name;
  final String description;
  final String imageUrl;
  final IconData icon;
  const _Cat(this.name, this.description, this.imageUrl, this.icon);
}

