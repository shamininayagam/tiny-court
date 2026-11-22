import '../../model/case.dart';
import '../../model/enums/case_category.dart';
import '../../model/enums/case_status.dart';
import '../../model/verdict.dart';
import '../../provider/app_providers.dart';
import '../../ui.dart';
import '../navigation/app_routes.dart';

/// Read-only case dossier view displaying parties, arguments, and verdict if decided.
class CaseDetailsScreen extends AppConsumerStatefulWidget {
  const CaseDetailsScreen({super.key, required this.caseId});

  final String caseId;

  @override
  CaseDetailsScreenState createState() => CaseDetailsScreenState();
}

class CaseDetailsScreenState extends AppConsumerState<CaseDetailsScreen> {
  Case? _courtCase;
  Verdict? _verdict;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadCaseDetails();
  }

  Future<void> _loadCaseDetails() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final repo = ref.read(appRepositoryProvider);
      final courtCase = await repo.caseService.getCaseById(widget.caseId);
      Verdict? verdict;
      if (courtCase.status == CaseStatus.decided) {
        try {
          verdict = await repo.verdictService.getVerdictByCaseId(widget.caseId);
        } catch (_) {
          // Verdict might not exist yet if status was manually changed
        }
      }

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

  void _onEnterCourtroom() {
    CourtroomRoute(id: widget.caseId).push(context);
  }

  void _onViewFullVerdict() {
    VerdictDetailsRoute(id: widget.caseId).push(context);
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;

    return Scaffold(
      backgroundColor: colors.bg,
      appBar: AppBar(
        title: AppText(
          'Case File',
          style: AppTextStyle.titleMedium,
          fontWeight: FontWeight.w800,
          color: colors.darkBrown,
        ),
        backgroundColor: colors.bg,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.share_outlined, color: colors.darkBrown),
            onPressed: _onViewFullVerdict,
          ),
        ],
      ),
      body: SafeArea(
        child: _isLoading
            ? Center(
                child: CircularProgressIndicator(color: colors.gavelGold),
              )
            : _errorMessage != null || _courtCase == null
                ? _CaseDetailsErrorView(
                    message: _errorMessage ?? strings.errorCaseNotFound,
                    onRetry: _loadCaseDetails,
                  )
                : _CaseDetailsContentView(
                    courtCase: _courtCase!,
                    verdict: _verdict,
                    onEnterCourtroom: _onEnterCourtroom,
                    onViewFullVerdict: _onViewFullVerdict,
                  ),
      ),
    );
  }
}

class _CaseDetailsErrorView extends StatelessWidget {
  const _CaseDetailsErrorView({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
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

class _CaseDetailsContentView extends StatelessWidget {
  const _CaseDetailsContentView({
    required this.courtCase,
    required this.verdict,
    required this.onEnterCourtroom,
    required this.onViewFullVerdict,
  });

  final Case courtCase;
  final Verdict? verdict;
  final VoidCallback onEnterCourtroom;
  final VoidCallback onViewFullVerdict;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;

    return SingleChildScrollView(
      padding: AppSpacing.screenGutter,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _CaseDetailsHeaderCard(courtCase: courtCase),
          const SizedBox(height: AppSpacing.base),
          ArgumentScrollCard(
            plaintiffName: courtCase.plaintiffName,
            plaintiffArgument: courtCase.plaintiffArgument,
            defendantName: courtCase.defendantName,
            defendantArgument: courtCase.defendantArgument,
            showVsBadge: true,
          ),
          const SizedBox(height: AppSpacing.base),
          if (courtCase.status == CaseStatus.decided && verdict != null) ...[
            _DecidedVerdictPreviewCard(
              verdict: verdict!,
              onViewFull: onViewFullVerdict,
            ),
            const SizedBox(height: AppSpacing.base),
            AppButton(
              label: 'Share Verdict',
              icon: const Icon(Icons.share, size: 18.0, color: Colors.white),
              isFullWidth: true,
              variant: AppButtonVariant.burgundyPrimary,
              onPressed: onViewFullVerdict,
            ),
          ] else ...[
            AppButton(
              label: strings.caseDetailsEnterCourt,
              isFullWidth: true,
              variant: AppButtonVariant.burgundyPrimary,
              onPressed: onEnterCourtroom,
            ),
          ],
          const SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }
}

class _CaseDetailsHeaderCard extends StatelessWidget {
  const _CaseDetailsHeaderCard({required this.courtCase});

  final Case courtCase;

  String _getCategoryEmoji(CaseCategory category) {
    return switch (category) {
      CaseCategory.food => '🍕',
      CaseCategory.friendship => '👥',
      CaseCategory.relationships => '💖',
      CaseCategory.work => '💼',
      CaseCategory.random => '🎲',
      _ => '⚖️',
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final bool isDecided = courtCase.status == CaseStatus.decided;

    return ParchmentCard(
      padding: AppSpacing.p16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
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
                    _getCategoryEmoji(courtCase.category),
                    style: const TextStyle(fontSize: 22.0),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.m),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppText(
                          courtCase.caseNumber,
                          style: AppTextStyle.caption,
                          color: colors.darkBrown,
                          fontWeight: FontWeight.w800,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 3.0),
                          decoration: BoxDecoration(
                            color: isDecided ? colors.mintGreen : colors.defendantPeriwinkle,
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: AppText(
                            isDecided ? 'Decided' : 'Submitted',
                            style: AppTextStyle.caption,
                            color: isDecided ? colors.mutedGreen : colors.softBlue,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2.0),
                    AppText(
                      courtCase.title,
                      style: AppTextStyle.titleMedium,
                      color: colors.darkBrown,
                      fontWeight: FontWeight.w800,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 3.0),
            decoration: BoxDecoration(
              color: colors.surface2,
              borderRadius: BorderRadius.circular(6.0),
            ),
            child: AppText(
              courtCase.category.displayName,
              style: AppTextStyle.caption,
              color: colors.text2,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (courtCase.description != null &&
              courtCase.description!.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.s),
            AppText(
              courtCase.description!,
              style: AppTextStyle.bodyMedium,
              color: colors.text2,
            ),
          ],
        ],
      ),
    );
  }
}

class _DecidedVerdictPreviewCard extends StatelessWidget {
  const _DecidedVerdictPreviewCard({
    required this.verdict,
    required this.onViewFull,
  });

  final Verdict verdict;
  final VoidCallback onViewFull;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;

    return ParchmentCard(
      padding: AppSpacing.p16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.gavel_rounded, size: 20, color: colors.burgundy),
              const SizedBox(width: AppSpacing.s),
              AppText(
                strings.caseDetailsVerdictTitle,
                style: AppTextStyle.titleMedium,
                color: colors.burgundy,
                fontWeight: FontWeight.w800,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s),
          Center(
            child: VerdictStamp(
              verdictType: verdict.verdictType,
              isAnimated: false,
            ),
          ),
          const SizedBox(height: AppSpacing.s),
          AppText(
            verdict.judgeStatement,
            style: AppTextStyle.bodyMedium,
            color: colors.darkBrown,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            italic: true,
          ),
          const SizedBox(height: AppSpacing.s),
          Container(
            padding: const EdgeInsets.all(AppSpacing.s),
            decoration: BoxDecoration(
              color: colors.surface2,
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Row(
              children: [
                Icon(Icons.gavel, size: 16.0, color: colors.antiqueGold),
                const SizedBox(width: 8.0),
                Expanded(
                  child: AppText(
                    verdict.punishment,
                    style: AppTextStyle.caption,
                    color: colors.darkBrown,
                    fontWeight: FontWeight.w600,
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
