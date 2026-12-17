import 'package:flutter/material.dart';

import '../privacy_colors.dart';
import '../privacy_tone_enum.dart';

/// One privacy question with its short answer, coloured by how exposed the titles are. Every cell has the same
/// height, whatever the answer.
class PrivacyStatusCellWidget extends StatelessWidget {
  const PrivacyStatusCellWidget({
    super.key,
    required this.question,
    required this.answer,
    required this.tone,
    this.answerDetails = '',
    this.height = 96,
  });

  final String question;

  /// A few words: the cell has room for two lines.
  final String answer;

  /// The full answer, on hover.
  final String answerDetails;

  final PrivacyToneEnum tone;

  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = PrivacyColors(brightness: theme.brightness);
    final foreground = colors.foregroundOf(tone);

    return Tooltip(
      message: answerDetails,
      child: Container(
        height: height,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: colors.backgroundOf(tone),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: foreground.withValues(alpha: 0.4)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Icon(colors.iconOf(tone), color: foreground, size: 28),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(
                    question,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: foreground,
                    ),
                  ),
                  Text(
                    answer,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: foreground,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
