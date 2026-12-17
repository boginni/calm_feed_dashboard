import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/provider_config_entity.dart';

/// Off, working, or why not: no key, resting after errors. Its last error shows on hover.
class ProviderStatusWidget extends StatelessWidget {
  const ProviderStatusWidget({super.key, required this.provider});

  final ProviderConfigEntity provider;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final status = provider.status;
    final isCoolingDown = status?.isCoolingDown ?? false;
    final lastError = status?.lastError ?? '';
    final hasKey = provider.hasKey || provider.isTest;

    if (provider.isEnabled == false) {
      return StatusDotWidget(label: l10n.off, color: scheme.outline);
    }

    if (hasKey == false) {
      return StatusDotWidget(label: l10n.no_api_key, color: scheme.error);
    }

    if (isCoolingDown) {
      return Tooltip(
        message: lastError,
        child: StatusDotWidget(
          label: l10n.resting_after_errors,
          color: scheme.error,
        ),
      );
    }

    return Tooltip(
      message: lastError,
      child: StatusDotWidget(label: l10n.working, color: scheme.primary),
    );
  }
}
