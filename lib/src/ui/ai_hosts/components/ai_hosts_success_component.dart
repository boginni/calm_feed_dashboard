import 'package:flutter/material.dart';

import '../../../domain/dto/entities/host_entity.dart';
import '../../../domain/dto/entities/own_ai_hosts_entity.dart';
import '../../navigation/components/card_columns_component.dart';
import 'own_ai_hosts_card.dart';

class AiHostsSuccessComponent extends StatelessWidget {
  const AiHostsSuccessComponent({
    super.key,
    required this.ownHosts,
    required this.onInInfrastructureChanged,
  });

  final OwnAiHostsEntity ownHosts;

  final void Function(HostEntity host, bool isInInfrastructure)
  onInInfrastructureChanged;

  @override
  Widget build(BuildContext context) {
    return CardColumnsComponent(
      left: [
        OwnAiHostsCard(
          hosts: ownHosts.hosts,
          canChangeInfrastructure: ownHosts.isAdmin,
          onInInfrastructureChanged: onInInfrastructureChanged,
        ),
      ],
    );
  }
}
