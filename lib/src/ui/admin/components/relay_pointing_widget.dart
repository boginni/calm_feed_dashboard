import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/relay_server_entity.dart';

/// Whether users are sent to this relay, or a button to send them; nothing for a relay with no address.
class RelayPointingWidget extends StatelessWidget {
  const RelayPointingWidget({
    super.key,
    required this.relay,
    required this.onPointUsers,
  });

  final RelayServerEntity relay;

  final VoidCallback onPointUsers;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    if (relay.isPointedTo) {
      return StatusDotWidget(
        label: l10n.users_are_pointed_here,
        color: Theme.of(context).colorScheme.primary,
      );
    }

    if (relay.url.isEmpty) {
      return const Text('–');
    }

    return TextButton(
      onPressed: onPointUsers,
      child: Text(l10n.point_users_here),
    );
  }
}
