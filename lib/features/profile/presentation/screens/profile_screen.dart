import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.settings))],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfileHeader(user),
            const SizedBox(height: 24),
            _buildRatingSection(user),
            const SizedBox(height: 24),
            _buildStatsSection(),
            const SizedBox(height: 24),
            _buildQuickActions(context, ref),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(user) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor: AppColors.primary,
            child: Text(
              user?.firstName?.substring(0, 1).toUpperCase() ?? 'U',
              style: AppTextStyles.headlineMedium.copyWith(
                color: AppColors.onPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            user?.fullName ?? 'User Name',
            style: AppTextStyles.headlineSmall.copyWith(fontWeight: FontWeight.w600),
          ),
          if (user?.location != null) ...[
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.location_on, size: 16, color: AppColors.onSurfaceVariant),
                const SizedBox(width: 4),
                Text(user!.location!, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.onSurfaceVariant)),
              ],
            ),
          ],
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.edit, size: 16),
            label: const Text('Edit Profile'),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingSection(user) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Ratings', style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w600)),
              const Spacer(),
              TextButton.icon(onPressed: () {}, icon: const Icon(Icons.sync, size: 16), label: const Text('Sync')),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _buildRatingCard('UTPR', user?.utprRating?.toStringAsFixed(2) ?? '--', AppColors.primary)),
              const SizedBox(width: 16),
              Expanded(child: _buildRatingCard('DUPR', user?.duprRating?.toStringAsFixed(2) ?? '--', AppColors.secondary)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRatingCard(String title, String rating, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.labelLarge.copyWith(color: color, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text(rating, style: AppTextStyles.headlineMedium.copyWith(color: color, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  Widget _buildStatsSection() {
    final stats = [
      {'label': 'Matches', 'value': '23', 'icon': Icons.sports_tennis},
      {'label': 'Win Rate', 'value': '74%', 'icon': Icons.trending_up},
      {'label': 'Friends', 'value': '15', 'icon': Icons.people},
      {'label': 'Courts', 'value': '8', 'icon': Icons.location_on},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Statistics', style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.5,
            ),
            itemCount: stats.length,
            itemBuilder: (context, index) {
              final stat = stats[index];
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.outlineVariant),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(stat['icon'] as IconData, color: AppColors.primary, size: 24),
                    const SizedBox(height: 8),
                    Text(stat['value'] as String, style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.w700)),
                    Text(stat['label'] as String, style: AppTextStyles.bodySmall.copyWith(color: AppColors.onSurfaceVariant)),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context, WidgetRef ref) {
    final actions = [
      {'title': 'Rating Sync', 'subtitle': 'Sync with UTPR/DUPR', 'icon': Icons.sync, 'color': AppColors.primary},
      {'title': 'Match History', 'subtitle': 'View all matches', 'icon': Icons.history, 'color': AppColors.secondary},
      {'title': 'Settings', 'subtitle': 'App preferences', 'icon': Icons.settings, 'color': AppColors.tertiary},
      {'title': 'Sign Out', 'subtitle': 'Log out of account', 'icon': Icons.logout, 'color': AppColors.error},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Quick Actions', style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          ...actions.map((action) => Container(
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.outlineVariant),
            ),
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: (action['color'] as Color).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(action['icon'] as IconData, color: action['color'] as Color, size: 20),
              ),
              title: Text(action['title'] as String, style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
              subtitle: Text(action['subtitle'] as String, style: AppTextStyles.bodySmall.copyWith(color: AppColors.onSurfaceVariant)),
              trailing: Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.onSurfaceVariant),
              onTap: () {
                if (action['title'] == 'Sign Out') {
                  _showSignOutDialog(context, ref);
                }
              },
            ),
          )),
        ],
      ),
    );
  }

  void _showSignOutDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(authProvider.notifier).signOut();
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error, foregroundColor: AppColors.onError),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}