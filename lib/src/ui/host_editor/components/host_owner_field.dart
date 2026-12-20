import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/user_profile_entity.dart';

/// Whose PC it is: its owner's titles go to it first.
class HostOwnerField extends StatelessWidget {
  const HostOwnerField({
    super.key,
    required this.ownerId,
    required this.users,
    required this.onChanged,
  });

  /// Empty when it belongs to nobody.
  final String ownerId;

  final List<UserProfileEntity> users;

  /// Null while saving.
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isKnown = users.any((user) => user.id == ownerId);
    final onChanged = this.onChanged;

    return DropdownButtonFormField<String>(
      initialValue: isKnown ? ownerId : '',
      isExpanded: true,
      decoration: InputDecoration(labelText: l10n.owner),
      items: [
        DropdownMenuItem(value: '', child: Text(l10n.nobody)),

        for (final user in users)
          DropdownMenuItem(
            value: user.id,
            child: Text(
              user.email.isEmpty ? user.id : user.email,
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: onChanged == null
          ? null
          : (ownerId) => onChanged(ownerId ?? ''),
    );
  }
}
