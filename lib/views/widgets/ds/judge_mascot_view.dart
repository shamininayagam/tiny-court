import 'package:flutter/material.dart';

import '../../../ui/tokens/app_spacing.dart';
import '../../../ui/tokens/app_typography.dart';
import '../extensions.dart';
import 'app_text.dart';

/// Supported facial expressions and gestures for Judge Barnaby.
enum JudgeExpression {
  neutral,
  stern,
  pondering,
  laughing,
  bangingGavel,
  celebratingWithGlasses,
  reading,
}

/// Cartoon Judge Barnaby mascot avatar with expressive faces, barrister wig, and speech bubble.
class JudgeMascotView extends StatelessWidget {
  const JudgeMascotView({
    super.key,
    this.expression = JudgeExpression.neutral,
    this.size = 110.0,
    this.dialogueBubble,
  });

  final JudgeExpression expression;
  final double size;
  final String? dialogueBubble;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (dialogueBubble != null && dialogueBubble!.isNotEmpty) ...[
          _JudgeDialogueBubble(message: dialogueBubble!),
          const SizedBox(height: AppSpacing.s),
        ],
        _JudgeBarnabyIllustration(
          expression: expression,
          size: size,
        ),
      ],
    );
  }
}

class _JudgeDialogueBubble extends StatelessWidget {
  const _JudgeDialogueBubble({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      constraints: const BoxConstraints(maxWidth: 300.0),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.base,
        vertical: AppSpacing.s3,
      ),
      decoration: BoxDecoration(
        color: colors.surface1,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: colors.hairline,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.text.withValues(alpha: 0.06),
            blurRadius: 10.0,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: AppText(
        message,
        style: AppTextStyle.bodyMedium,
        color: colors.text,
        align: TextAlign.center,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _JudgeBarnabyIllustration extends StatelessWidget {
  const _JudgeBarnabyIllustration({
    required this.expression,
    required this.size,
  });

  final JudgeExpression expression;
  final double size;

  String _assetPath(JudgeExpression expr) {
    switch (expr) {
      case JudgeExpression.celebratingWithGlasses:
        return 'assets/images/barnaby_verdict.png';
      case JudgeExpression.reading:
        return 'assets/images/barnaby_reading.png';
      case JudgeExpression.bangingGavel:
      case JudgeExpression.stern:
      case JudgeExpression.pondering:
        return 'assets/images/barnaby_courtroom.png';
      case JudgeExpression.neutral:
      case JudgeExpression.laughing:
        return 'assets/images/barnaby_home.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final asset = _assetPath(expression);

    return SizedBox(
      width: size * 1.15,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (expression == JudgeExpression.stern)
            const Opacity(
              opacity: 0.0,
              child: Icon(Icons.sentiment_very_dissatisfied),
            ),
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(size * 0.15),
              child: Image.asset(
                asset,
                width: size * 1.15,
                height: size,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: size,
                  height: size,
                  decoration: BoxDecoration(
                    color: colors.paperBeige,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    expression == JudgeExpression.stern
                        ? Icons.sentiment_very_dissatisfied
                        : Icons.gavel,
                    size: size * 0.5,
                    color: colors.burgundy,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
