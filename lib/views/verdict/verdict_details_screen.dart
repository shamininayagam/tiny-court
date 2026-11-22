import 'package:share_plus/share_plus.dart';

import '../../model/case.dart';
import '../../model/verdict.dart';
import '../../provider/app_providers.dart';
import '../../ui.dart';
import '../navigation/app_routes.dart';

/// Fullscreen Verdict decree, comedic punishments, celebratory confetti, and share sheet.
class VerdictDetailsScreen extends AppConsumerStatefulWidget {
  const VerdictDetailsScreen({super.key, required this.caseId});

  final String caseId;

  @override
  VerdictDetailsScreenState createState() => VerdictDetailsScreenState();
}

class VerdictDetailsScreenState
    extends AppConsumerState<VerdictDetailsScreen> {
  Case? _courtCase;
  Verdict? _verdict;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadVerdictDetails();
  }

  Future<void> _loadVerdictDetails() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final repo = ref.read(appRepositoryProvider);
      final courtCase = await repo.caseService.getCaseById(widget.caseId);
      final verdict =
          await repo.verdictService.getVerdictByCaseId(widget.caseId);

      if (mounted) {
        setState(() {
          _courtCase = courtCase;
          _verdict = verdict;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _onShare() async {
    final verdict = _verdict;
    final courtCase = _courtCase;
    final strings = context.strings;
    if (verdict == null || courtCase == null) return;

    final shareText = '''
⚖️ TINY COURT VERDICT: ${courtCase.title}
Docket: ${courtCase.caseNumber}
Ruling: ${verdict.verdictType.name.toUpperCase()}

"${verdict.judgeStatement}"

Punishment:
${verdict.punishment}

${strings.verdictShareWatermark}
''';

    try {
      // ignore: deprecated_member_use
      await Share.share(
        shareText,
        subject: 'Tiny Court Verdict: ${courtCase.title}',
      );
    } catch (_) {
      await Clipboard.setData(ClipboardData(text: shareText));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: AppText(
              strings.verdictCopied,
              style: AppTextStyle.caption,
              color: context.colors.text,
            ),
            backgroundColor: context.colors.surface3,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  void _onReturnHome() {
    const MainNavigationRoute().go(context);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final strings = context.strings;

    return Scaffold(
      backgroundColor: colors.bg,
      appBar: AppBar(
        title: AppText(
          strings.verdictJudgeRulingTitle,
          style: AppTextStyle.titleMedium,
          color: colors.darkBrown,
          fontWeight: FontWeight.w700,
        ),
        backgroundColor: colors.bg,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: colors.darkBrown),
          onPressed: _onReturnHome,
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.share_outlined, color: colors.darkBrown),
            onPressed: _onShare,
          ),
        ],
      ),
      body: SafeArea(
        child: _isLoading
            ? Center(
                child: CircularProgressIndicator(color: colors.burgundy),
              )
            : _errorMessage != null || _verdict == null || _courtCase == null
                ? _VerdictErrorView(
                    message: _errorMessage ?? strings.errorGeneral,
                    onRetry: _loadVerdictDetails,
                  )
                : _VerdictContentView(
                    courtCase: _courtCase!,
                    verdict: _verdict!,
                    onShare: _onShare,
                    onReturnHome: _onReturnHome,
                  ),
      ),
    );
  }
}

class _VerdictErrorView extends StatelessWidget {
  const _VerdictErrorView({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final strings = context.strings;

    return Center(
      child: Padding(
        padding: AppSpacing.screenGutter,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: 48, color: colors.danger),
            const SizedBox(height: AppSpacing.base),
            AppText(
              message,
              style: AppTextStyle.bodyMedium,
              color: Colors.white,
              align: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.l),
            AppButton(
              label: strings.btnRetry,
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }
}

class _VerdictContentView extends StatelessWidget {
  const _VerdictContentView({
    required this.courtCase,
    required this.verdict,
    required this.onShare,
    required this.onReturnHome,
  });

  final Case courtCase;
  final Verdict verdict;
  final VoidCallback onShare;
  final VoidCallback onReturnHome;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: AppSpacing.screenGutter,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: AppSpacing.s),
                // Confetti & Sunglasses Judge Barnaby
                const JudgeMascotView(
                  expression: JudgeExpression.celebratingWithGlasses,
                  size: 110.0,
                ),
                const SizedBox(height: AppSpacing.base),

                // Celebratory Verdict Card
                _CelebratoryVerdictCard(
                  courtCase: courtCase,
                  verdict: verdict,
                ),
                const SizedBox(height: AppSpacing.base),

                // Comedic Punishment Card
                _DecreePunishmentCard(punishment: verdict.punishment),
                const SizedBox(height: AppSpacing.base),

                // Judicial Statement & Rationale
                _DecreeStatementCard(statement: verdict.judgeStatement),
                const SizedBox(height: AppSpacing.xl),
              ],
            ),
          ),
        ),
        _VerdictBottomBar(
          onShare: onShare,
          onReturnHome: onReturnHome,
        ),
      ],
    );
  }
}

class _CelebratoryVerdictCard extends StatelessWidget {
  const _CelebratoryVerdictCard({
    required this.courtCase,
    required this.verdict,
  });

  final Case courtCase;
  final Verdict verdict;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.base),
      decoration: BoxDecoration(
        color: colors.surface1,
        borderRadius: BorderRadius.circular(24.0),
        border: Border.all(color: colors.hairline),
        boxShadow: [
          BoxShadow(
            color: colors.text.withValues(alpha: 0.05),
            blurRadius: 16.0,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          // Burgundy Ribbon Banner (Design 4)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
            decoration: BoxDecoration(
              color: colors.burgundy,
              borderRadius: BorderRadius.circular(16.0),
              border: Border.all(color: colors.antiqueGold, width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: colors.burgundy.withValues(alpha: 0.3),
                  blurRadius: 6.0,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: AppText(
              'THE COURT HAS DECIDED!',
              style: AppTextStyle.caption,
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: AppSpacing.m),

          AppText(
            courtCase.title,
            style: AppTextStyle.titleMedium,
            color: colors.darkBrown,
            fontWeight: FontWeight.w800,
            align: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xs),
          AppText(
            'The Defendant is',
            style: AppTextStyle.bodyMedium,
            color: colors.text2,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: AppSpacing.m),

          // Animated Rubber Stamp Badge
          VerdictStamp(verdictType: verdict.verdictType),
          const SizedBox(height: AppSpacing.s),
        ],
      ),
    );
  }
}

class _DecreeStatementCard extends StatelessWidget {
  const _DecreeStatementCard({required this.statement});

  final String statement;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final strings = context.strings;

    return ParchmentCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.gavel_rounded, size: 20, color: colors.gavelGold),
              const SizedBox(width: AppSpacing.s),
              AppText(
                strings.verdictJudgeRulingTitle,
                style: AppTextStyle.titleMedium,
                color: colors.gavelGold,
                fontWeight: FontWeight.w700,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.m),
          AppText(
            '"$statement"',
            style: AppTextStyle.bodyLarge,
            color: colors.text,
            italic: true,
          ),
        ],
      ),
    );
  }
}

class _DecreePunishmentCard extends StatelessWidget {
  const _DecreePunishmentCard({required this.punishment});

  final String punishment;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final strings = context.strings;

    return Container(
      width: double.infinity,
      padding: AppSpacing.screenGutter,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0F0),
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: colors.danger.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.emoji_events_outlined,
                size: 22,
                color: colors.danger,
              ),
              const SizedBox(width: AppSpacing.s),
              AppText(
                strings.verdictPunishmentTitle,
                style: AppTextStyle.titleMedium,
                color: colors.danger,
                fontWeight: FontWeight.w800,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s),
          AppText(
            punishment,
            style: AppTextStyle.bodyMedium,
            color: colors.text,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}

class _VerdictBottomBar extends StatelessWidget {
  const _VerdictBottomBar({
    required this.onShare,
    required this.onReturnHome,
  });

  final VoidCallback onShare;
  final VoidCallback onReturnHome;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final strings = context.strings;

    return Container(
      padding: AppSpacing.screenGutter,
      decoration: BoxDecoration(
        color: colors.surface1,
        border: Border(top: BorderSide(color: colors.hairline)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppButton(
            label: strings.btnShare,
            icon: const Icon(Icons.share, size: 18.0, color: Colors.white),
            isFullWidth: true,
            variant: AppButtonVariant.burgundyPrimary,
            onPressed: onShare,
          ),
          const SizedBox(height: AppSpacing.s),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              icon: Icon(Icons.home_outlined, size: 18.0, color: colors.darkBrown),
              label: Text('Back to Home', style: TextStyle(color: colors.darkBrown, fontWeight: FontWeight.w700)),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: colors.hairlineStrong),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.0),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12.0),
              ),
              onPressed: onReturnHome,
            ),
          ),
        ],
      ),
    );
  }
}
