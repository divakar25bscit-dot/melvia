import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.borderLight),
            ),
            child: Row(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.08),
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFFE8D6C6)),
                  ),
                  child: const Icon(Icons.person_rounded, color: AppColors.primary, size: 32),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Guest Explorer', style: AppTextStyles.headlineSmall.copyWith(fontSize: 26)),
                      const SizedBox(height: 4),
                      Text('Discovering musical heritage', style: AppTextStyles.bodyMedium),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _SectionTitle('APP'),
          _Tile(
            icon: Icons.info_outline_rounded,
            title: 'About Melvia',
            subtitle: 'Our mission and cultural vision',
            onTap: () => context.push('/about'),
          ),
          _Tile(
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy Policy',
            subtitle: 'How your data is handled',
            onTap: () => _showInfoSheet(
              context,
              title: 'Privacy Policy',
              body:
                  'Melvia respects your privacy.\n\n• Melvia stores your favorite instruments locally on your device using on-device storage (SharedPreferences).\n• Melvia does not require an account and does not collect personal information.\n• Instrument images are loaded from the internet (Unsplash) to provide a rich visual experience.\n\nYou can clear your saved favorites at any time from the Favorites screen.',
            ),
          ),
          _Tile(
            icon: Icons.palette_outlined,
            title: 'Theme',
            subtitle: 'Melvia Heritage (Light)',
            onTap: () => _showInfoSheet(
              context,
              title: 'Theme',
              body:
                  'Melvia uses a premium cultural heritage theme inspired by museum galleries.\n\nPalette: Deep Burgundy, Antique Gold, and Warm Cream.\n\nA dark theme can be added in a future update.',
            ),
          ),
          _Tile(
            icon: Icons.help_outline_rounded,
            title: 'Help & Support',
            subtitle: 'Tips for using Melvia',
            onTap: () => _showInfoSheet(
              context,
              title: 'Help & Support',
              body:
                  'Getting started:\n\n• Use Explore to search and filter instruments by category, country, or region.\n• Tap an instrument to read its story and cultural background.\n• Tap the heart to save instruments to your Favorites collection.\n• Visit Discover for cultural facts and featured stories.\n\nFor support, contact: support@melvia.app (sample).',
            ),
          ),
          const SizedBox(height: 18),
          _SectionTitle('ABOUT THIS VERSION'),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.surfaceWarm,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.library_music_outlined, color: AppColors.primary),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Melvia', style: AppTextStyles.titleMedium),
                      const SizedBox(height: 2),
                      Text('Version 1.0.0 (1)', style: AppTextStyles.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Center(
            child: Text(
              'Made with care for cultural heritage.',
              style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }

  static void _showInfoSheet(BuildContext context, {required String title, required String body}) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 14, 22, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 42,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD8CCBC),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(title, style: AppTextStyles.headlineMedium),
                const SizedBox(height: 12),
                Text(body, style: AppTextStyles.bodyMedium.copyWith(height: 1.8)),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('CLOSE'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: AppTextStyles.labelMedium.copyWith(color: AppColors.primary, letterSpacing: 1.6),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.icon, required this.title, required this.subtitle, required this.onTap});
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: ListTile(
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.07),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.primary),
        ),
        title: Text(title, style: AppTextStyles.titleMedium),
        subtitle: Text(subtitle, style: AppTextStyles.bodySmall),
        trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
      ),
    );
  }
}

