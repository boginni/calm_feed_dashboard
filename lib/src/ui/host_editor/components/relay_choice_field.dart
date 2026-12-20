import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/relay_server_entity.dart';

/// Which relay uses an AI provider or a PC, with each relay's address.
class RelayChoiceField extends StatelessWidget {
  const RelayChoiceField({
    super.key,
    required this.relayId,
    required this.relays,
    required this.emptyLabel,
    required this.onChanged,
  });

  /// Empty for [emptyLabel].
  final String relayId;

  final List<RelayServerEntity> relays;

  /// What an empty choice means: every relay, or the one users are pointed to.
  final String emptyLabel;

  /// Null while saving.
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isKnown = relays.any((relay) => relay.id == relayId);
    final onChanged = this.onChanged;

    return DropdownButtonFormField<String>(
      initialValue: isKnown ? relayId : '',
      isExpanded: true,
      decoration: InputDecoration(labelText: l10n.relay),
      items: [
        DropdownMenuItem(value: '', child: Text(emptyLabel)),

        for (final relay in relays)
          DropdownMenuItem(
            value: relay.id,
            child: Text(
              relay.url.isEmpty
                  ? relay.name
                  : l10n.x_at_y(relay.name, relay.url),
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: onChanged == null
          ? null
          : (relayId) => onChanged(relayId ?? ''),
    );
  }
}
