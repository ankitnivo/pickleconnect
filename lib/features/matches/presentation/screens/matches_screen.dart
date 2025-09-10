import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class MatchesScreen extends ConsumerStatefulWidget {
  const MatchesScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<MatchesScreen> createState() => _MatchesScreenState();
}

class _MatchesScreenState extends ConsumerState<MatchesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, String>> _upcoming = [
    {
      'type': 'Doubles',
      'opponent': 'Alex & Pat',
      'when': 'Sep 05 • 18:00',
      'where': 'Pacific Club – Court 2',
      'status': 'Confirmed',
    },
    {
      'type': 'Singles',
      'opponent': 'Mike R.',
      'when': 'Sep 07 • 10:00',
      'where': 'Austin Indoor – Court 5',
      'status': 'Pending',
    },
  ];

  final List<Map<String, String>> _past = [
    {
      'type': 'Doubles',
      'opponent': 'Taylor & Jordan',
      'when': 'Sep 01',
      'result': 'Won 11-7, 11-9',
    },
    {
      'type': 'Singles',
      'opponent': 'Casey B.',
      'when': 'Aug 28',
      'result': 'Lost 9-11, 11-8, 8-11',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: cs.background,
      appBar: AppBar(
        backgroundColor: cs.surface,
        elevation: 0,
        title: Text(
          'Matches',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: cs.primary,
          labelStyle: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w600),
          tabs: const [
            Tab(text: 'Upcoming'),
            Tab(text: 'Past'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildList(_upcoming, isUpcoming: true),
          _buildList(_past,   isUpcoming: false),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: cs.primary,
        foregroundColor: cs.onPrimary,
        icon: const Icon(Icons.add),
        label: const Text('New Match'),
        onPressed: () {},
      ),
    );
  }

  Widget _buildList(List<Map<String, String>> items, { required bool isUpcoming }) {
    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, i) {
        final m = items[i];
        return _MatchCard(
          type:     m['type']!,
          opponent: m['opponent']!,
          when:     m['when']!,
          where:    m['where']  ?? '',
          status:   m['status'] ?? m['result']!,
          isUpcoming: isUpcoming,
        );
      },
    );
  }
}

class _MatchCard extends StatelessWidget {
  final String type, opponent, when, where, status;
  final bool isUpcoming;
  const _MatchCard({
    required this.type, required this.opponent,
    required this.when, required this.where,
    required this.status, required this.isUpcoming,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final accent = isUpcoming ? cs.primary : (status.startsWith('W') ? AppColors.winGreen : AppColors.lossRed);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [accent.withOpacity(0.15), cs.surface],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accent.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: accent.withOpacity(0.1),
            blurRadius: 12, offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: accent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(type, style: AppTextStyles.labelMedium.copyWith(color: accent)),
              ),
              const Spacer(),
              Text(
                status,
                style: AppTextStyles.labelMedium.copyWith(color: accent, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'vs $opponent',
            style: AppTextStyles.titleMedium.copyWith(color: cs.onSurface, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(when, style: AppTextStyles.bodySmall.copyWith(color: cs.onSurfaceVariant)),
          if (isUpcoming) ...[
            const SizedBox(height: 4),
            Text(where, style: AppTextStyles.bodySmall.copyWith(color: cs.onSurfaceVariant)),
          ],
        ],
      ),
    );
  }
}
