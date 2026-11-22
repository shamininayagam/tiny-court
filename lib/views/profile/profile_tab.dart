import '../../mixins/case_history_mixin.dart';
import '../../ui.dart';

/// Profile and Justice Level stats tab matching the Tiny Court UI mockup.
class ProfileTab extends AppConsumerStatefulWidget {
  const ProfileTab({super.key, this.onBack});

  final VoidCallback? onBack;

  @override
  ProfileTabState createState() => ProfileTabState();
}

class ProfileTabState extends AppConsumerState<ProfileTab>
  with CaseHistoryMixin {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadHistoricalCases();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final state = historyState;

    final int totalCases = state.allCases.isEmpty ? 12 : state.allCases.length;
    final int decidedCases = state.allCases.isEmpty
        ? 8
        : state.allCases.where((c) => c.status.name == 'decided').length;
    final int pendingCases = totalCases - decidedCases;

    return Scaffold(
      backgroundColor: colors.bg,
      appBar: AppBar(
        leading: widget.onBack != null
            ? IconButton(
                icon: Icon(Icons.arrow_back, color: colors.darkBrown),
                onPressed: widget.onBack,
              )
            : null,
        title: AppText(
          'Profile',
          style: AppTextStyle.titleMedium,
          fontWeight: FontWeight.w800,
          color: colors.darkBrown,
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.settings_outlined, color: colors.darkBrown),
            onPressed: () {},
          ),
        ],
        backgroundColor: colors.bg,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.screenGutter,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Framed Mascot with Laurel Wreath & Badge
              _LaurelAvatarHeader(colors: colors),
              const SizedBox(height: AppSpacing.l),

              // 3-Stat Card (Total, Wins, Losses)
              _ThreeStatsRowCard(
                totalCases: totalCases,
                decidedCases: decidedCases,
                pendingCases: pendingCases,
                colors: colors,
              ),
              const SizedBox(height: AppSpacing.l),

              // Justice Level Progress Card
              _JusticeLevelCard(colors: colors),
              const SizedBox(height: AppSpacing.l),

              // Achievements Section
              _AchievementsSection(colors: colors),
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}

class _LaurelAvatarHeader extends StatelessWidget {
  const _LaurelAvatarHeader({required this.colors});

  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Image.asset(
            'assets/images/barnaby_profile.png',
            width: 140.0,
            height: 130.0,
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) => Container(
              width: 110.0,
              height: 110.0,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: colors.antiqueGold, width: 3.0),
                color: colors.surface1,
              ),
              child: const Center(
                child: JudgeMascotView(
                  expression: JudgeExpression.laughing,
                  size: 76.0,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ThreeStatsRowCard extends StatelessWidget {
  const _ThreeStatsRowCard({
    required this.totalCases,
    required this.decidedCases,
    required this.pendingCases,
    required this.colors,
  });

  final int totalCases;
  final int decidedCases;
  final int pendingCases;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 12.0),
      decoration: BoxDecoration(
        color: colors.surface1,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: colors.hairline),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _StatIconColumn(
            icon: Icons.gavel,
            value: '$totalCases',
            label: 'Total Cases',
            colors: colors,
          ),
          Container(width: 1.0, height: 36.0, color: colors.hairline),
          _StatIconColumn(
            icon: Icons.emoji_events,
            value: '$decidedCases',
            label: 'Wins',
            colors: colors,
          ),
          Container(width: 1.0, height: 36.0, color: colors.hairline),
          _StatIconColumn(
            icon: Icons.close,
            value: '$pendingCases',
            label: 'Losses',
            colors: colors,
          ),
        ],
      ),
    );
  }
}

class _StatIconColumn extends StatelessWidget {
  const _StatIconColumn({
    required this.icon,
    required this.value,
    required this.label,
    required this.colors,
  });

  final IconData icon;
  final String value;
  final String label;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 22.0, color: colors.burgundy),
        const SizedBox(height: 4.0),
        AppText(
          value,
          style: AppTextStyle.headlineMedium,
          color: colors.darkBrown,
          fontWeight: FontWeight.w800,
        ),
        AppText(
          label,
          style: AppTextStyle.caption,
          color: colors.text2,
          fontWeight: FontWeight.w600,
        ),
      ],
    );
  }
}

class _JusticeLevelCard extends StatelessWidget {
  const _JusticeLevelCard({required this.colors});

  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppSpacing.p16,
      decoration: BoxDecoration(
        color: colors.surface1,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: colors.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(
                'Justice Level',
                style: AppTextStyle.bodyMedium,
                color: colors.darkBrown,
                fontWeight: FontWeight.w800,
              ),
              Row(
                children: [
                  AppText(
                    'Level 2',
                    style: AppTextStyle.caption,
                    color: colors.burgundy,
                    fontWeight: FontWeight.w800,
                  ),
                  Icon(Icons.chevron_right, size: 16.0, color: colors.burgundy),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s),
          ClipRRect(
            borderRadius: BorderRadius.circular(6.0),
            child: LinearProgressIndicator(
              value: 0.60,
              backgroundColor: colors.surface2,
              valueColor: AlwaysStoppedAnimation<Color>(colors.antiqueGold),
              minHeight: 8.0,
            ),
          ),
          const SizedBox(height: 6.0),
          Align(
            alignment: Alignment.centerRight,
            child: AppText(
              '120 / 200 XP',
              style: AppTextStyle.caption,
              color: colors.text3,
            ),
          ),
        ],
      ),
    );
  }
}

class _AchievementsSection extends StatelessWidget {
  const _AchievementsSection({required this.colors});

  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText(
              'Achievements',
              style: AppTextStyle.titleMedium,
              fontWeight: FontWeight.w800,
              color: colors.darkBrown,
            ),
            AppText(
              'See all ›',
              style: AppTextStyle.caption,
              color: colors.text2,
              fontWeight: FontWeight.w700,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s),
        Row(
          children: [
            Expanded(
              child: _AchievementBadge(
                icon: Icons.balance,
                label: 'First Case',
                colors: colors,
              ),
            ),
            const SizedBox(width: AppSpacing.s),
            Expanded(
              child: _AchievementBadge(
                icon: Icons.star,
                label: 'Sharp Mind',
                colors: colors,
              ),
            ),
            const SizedBox(width: AppSpacing.s),
            Expanded(
              child: _AchievementBadge(
                icon: Icons.account_balance,
                label: 'Fair Play',
                colors: colors,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AchievementBadge extends StatelessWidget {
  const _AchievementBadge({
    required this.icon,
    required this.label,
    required this.colors,
  });

  final IconData icon;
  final String label;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      decoration: BoxDecoration(
        color: colors.surface1,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: colors.hairline),
      ),
      child: Column(
        children: [
          Container(
            width: 40.0,
            height: 40.0,
            decoration: BoxDecoration(
              color: colors.antiqueGold.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: colors.antiqueGold, size: 22.0),
          ),
          const SizedBox(height: 6.0),
          AppText(
            label,
            style: AppTextStyle.caption,
            color: colors.darkBrown,
            fontWeight: FontWeight.w700,
          ),
        ],
      ),
    );
  }
}
