import '../../data/fixtures/suggested_cases_fixture.dart';
import '../../model/case.dart';
import '../../model/suggested_case.dart';
import '../../ui.dart';
import '../navigation/app_routes.dart';

/// Home Tab: Hero Judge Barnaby mascot, Quick Dispute CTA, Curated Templates, and Recent Cases.
class HomeTab extends AppConsumerWidget {
  const HomeTab({super.key, this.onOpenProfile});

  final VoidCallback? onOpenProfile;

  @override
  Widget buildApp(BuildContext context, AppRef ref) {
    final colors = context.colors;
    final strings = context.strings;
    final historyState = ref.caseHistoryState;

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.base),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: AppSpacing.s),
                // Top App Bar: ⚖️ Tiny Court & Profile Avatar Button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.balance, color: colors.antiqueGold, size: 28.0),
                        const SizedBox(width: 8.0),
                        AppText(
                          'Tiny Court',
                          style: AppTextStyle.titleLarge,
                          fontWeight: FontWeight.w900,
                          color: colors.darkBrown,
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: onOpenProfile,
                      borderRadius: BorderRadius.circular(20.0),
                      child: Container(
                        width: 38.0,
                        height: 38.0,
                        decoration: BoxDecoration(
                          color: colors.burgundy.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                          border: Border.all(color: colors.antiqueGold, width: 1.5),
                        ),
                        child: Icon(Icons.person, color: colors.burgundy, size: 22.0),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.base),

                // Greeting Card: "Good day, Your Honour!" + Mascot Judge Barnaby
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
                  decoration: BoxDecoration(
                    color: colors.surface1,
                    borderRadius: BorderRadius.circular(24.0),
                    border: Border.all(color: colors.hairline, width: 1.5),
                    boxShadow: [
                      BoxShadow(
                        color: colors.text.withValues(alpha: 0.04),
                        blurRadius: 10.0,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                              'Good day,\nYour Honour!',
                              style: AppTextStyle.titleLarge,
                              fontWeight: FontWeight.w900,
                              color: colors.darkBrown,
                            ),
                            const SizedBox(height: 6.0),
                            AppText(
                              "Got a disagreement?\nLet's settle it.",
                              style: AppTextStyle.bodyMedium,
                              color: colors.text2,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8.0),
                      const JudgeMascotView(
                        expression: JudgeExpression.laughing,
                        size: 80.0,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.base),

                // Primary CTA: Burgundy "Start a New Case"
                AppButton(
                  label: strings.btnQuickStart,
                  icon: const Icon(Icons.gavel, size: 20.0, color: Colors.white),
                  isFullWidth: true,
                  variant: AppButtonVariant.burgundyPrimary,
                  onPressed: () {
                    const CreateCaseRoute().push(context);
                  },
                ),
                const SizedBox(height: AppSpacing.l),

                // Cases Worth Bringing to Court
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText(
                      'Cases Worth Bringing to Court',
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
                _CasesWorthBringingGrid(
                  templates: SuggestedCasesFixture.catalog.take(3).toList(),
                ),
                const SizedBox(height: AppSpacing.l),

                // Recently in Court
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText(
                      'Recently in Court',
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
                if (historyState.allCases.isEmpty)
                  const _EmptyRecentCasesView()
                else
                  ...historyState.allCases.take(3).map(
                        (c) => _RecentCaseDocketItem(courtCase: c),
                      ),
                const SizedBox(height: AppSpacing.xl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CasesWorthBringingGrid extends StatelessWidget {
  const _CasesWorthBringingGrid({required this.templates});

  final List<SuggestedCase> templates;

  String _getEmoji(int index) {
    return switch (index) {
      0 => '🍕',
      1 => '🐾',
      2 => '☕',
      _ => '⚖️',
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Row(
      children: List.generate(templates.length, (index) {
        final template = templates[index];
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(
              right: index < templates.length - 1 ? AppSpacing.s : 0,
            ),
            child: InkWell(
              onTap: () {
                CreateCaseRoute(templateId: template.id).push(context);
              },
              borderRadius: BorderRadius.circular(16.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 14.0),
                decoration: BoxDecoration(
                  color: colors.surface1,
                  borderRadius: BorderRadius.circular(16.0),
                  border: Border.all(color: colors.hairline),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 44.0,
                      height: 44.0,
                      decoration: BoxDecoration(
                        color: colors.surface2,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          _getEmoji(index),
                          style: const TextStyle(fontSize: 22.0),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    AppText(
                      template.title,
                      style: AppTextStyle.caption,
                      color: colors.darkBrown,
                      fontWeight: FontWeight.w700,
                      align: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _RecentCaseDocketItem extends StatelessWidget {
  const _RecentCaseDocketItem({required this.courtCase});

  final Case courtCase;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.s),
      child: ParchmentCard(
        elevation: 1.0,
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
        onTap: () {
          if (courtCase.status.name == 'decided') {
            VerdictDetailsRoute(id: courtCase.id).push(context);
          } else {
            CaseDetailsRoute(id: courtCase.id).push(context);
          }
        },
        child: Row(
          children: [
            Container(
              width: 44.0,
              height: 44.0,
              decoration: BoxDecoration(
                color: colors.accent.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(14.0),
              ),
              child: Icon(
                Icons.balance,
                size: 22.0,
                color: colors.accent,
              ),
            ),
            const SizedBox(width: AppSpacing.m),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    courtCase.title,
                    style: AppTextStyle.bodyMedium,
                    color: colors.text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    fontWeight: FontWeight.w700,
                  ),
                  const SizedBox(height: 2.0),
                  AppText(
                    '${courtCase.plaintiffName} vs ${courtCase.defendantName}',
                    style: AppTextStyle.caption,
                    color: colors.text2,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
              decoration: BoxDecoration(
                color: courtCase.status.name == 'decided'
                    ? colors.mintGreen
                    : colors.surface2,
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: AppText(
                courtCase.status.name == 'decided'
                    ? 'Verdict Ready'
                    : courtCase.status.name.toUpperCase(),
                style: AppTextStyle.caption,
                color: courtCase.status.name == 'decided'
                    ? colors.mintGreenDark
                    : colors.text2,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyRecentCasesView extends StatelessWidget {
  const _EmptyRecentCasesView();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final strings = context.strings;

    return Container(
      padding: AppSpacing.p24,
      decoration: BoxDecoration(
        color: colors.surface1,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: colors.hairline),
      ),
      child: Center(
        child: AppText(
          strings.homeEmptyRecent,
          style: AppTextStyle.bodyMedium,
          color: colors.text2,
          align: TextAlign.center,
        ),
      ),
    );
  }
}
