import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/network_image.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('About Melvia')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: const Stack(
              children: [
                SizedBox(
                  height: 220,
                  width: double.infinity,
                  child: NetworkImageWithFallback(
                    imageUrl: 'https://images.unsplash.com/photo-1465821185615-20b3c2fbf41b?auto=format&fit=crop&w=1200&q=80',
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text('Melvia', style: AppTextStyles.displayMedium.copyWith(fontSize: 42)),
          const SizedBox(height: 6),
          Text('Discover. Learn. Preserve.', style: AppTextStyles.titleMedium.copyWith(color: AppColors.primary, fontStyle: FontStyle.italic)),
          const SizedBox(height: 16),
          Text(
            'Melvia is a digital cultural heritage platform dedicated to discovering, learning about, exploring, and preserving traditional musical instruments from cultures around the world.',
            style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textMuted, height: 1.85),
          ),
          const SizedBox(height: 22),
          _Block(
            icon: Icons.visibility_outlined,
            title: 'Our Vision',
            body:
                'A world where traditional musical heritage is accessible to everyone, and where the stories behind instruments are preserved with care for future generations.',
          ),
          _Block(
            icon: Icons.flag_outlined,
            title: 'Our Mission',
            body:
                'To connect curious minds with the rich traditions of musical craftsmanship and culture—through beautiful, accurate, and thoughtfully curated experiences.',
          ),
          _Block(
            icon: Icons.public_rounded,
            title: 'Cultural Preservation',
            body:
                'Traditional instruments carry the memory of communities, rituals, and artistry. Melvia supports cultural appreciation by presenting context, history, and significance alongside every instrument.',
          ),
          _Block(
            icon: Icons.menu_book_rounded,
            title: 'Why Traditional Instruments Matter',
            body:
                'From the resonance of a veena to the drone of a didgeridoo, traditional instruments reflect human creativity shaped by place and time. Learning about them nurtures respect for cultural diversity and keeps living traditions audible.',
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Our Promise', style: AppTextStyles.headlineSmall.copyWith(color: Colors.white, fontSize: 26)),
                const SizedBox(height: 8),
                Text(
                  'We present cultural information with respect and care. Traditions vary by community and continue to evolve, and we aim to share them thoughtfully and responsibly.',
                  style: AppTextStyles.bodyMedium.copyWith(color: const Color(0xFFEBDDD0), height: 1.8),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Block extends StatelessWidget {
  const _Block({required this.icon, required this.title, required this.body});
  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.titleLarge.copyWith(fontFamily: AppTextStyles.headlineSmall.fontFamily, fontSize: 24)),
                const SizedBox(height: 6),
                Text(body, style: AppTextStyles.bodyMedium.copyWith(height: 1.8)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

