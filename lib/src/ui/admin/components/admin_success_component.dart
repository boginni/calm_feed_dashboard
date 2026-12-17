import 'package:flutter/material.dart';

import '../../../domain/dto/entities/admin_dashboard_entity.dart';
import '../../../domain/dto/entities/host_entity.dart';
import '../../../domain/dto/entities/provider_config_entity.dart';
import '../../../domain/dto/entities/relay_server_entity.dart';
import '../../../domain/dto/entities/user_profile_entity.dart';
import '../../navigation/components/card_columns_component.dart';
import '../../navigation/navigation_section_enum.dart';
import 'admin_overview_component.dart';
import 'providers_card.dart';
import 'relay_hosts_card.dart';
import 'relay_servers_card.dart';

class AdminSuccessComponent extends StatelessWidget {
  const AdminSuccessComponent({
    super.key,
    required this.section,
    required this.dashboard,
    required this.now,
    required this.onEditUser,
    required this.onEditUsageSettings,
    required this.onAddProvider,
    required this.onEditProvider,
    required this.onRemoveProvider,
    required this.onProviderEnabledChanged,
    required this.onEditHost,
    required this.onRemoveHost,
    required this.onHostEnabledChanged,
    required this.onAddRelay,
    required this.onEditRelay,
    required this.onRemoveRelay,
    required this.onPointUsersToRelay,
    required this.onCopy,
  });

  /// Which admin page: the overview, the infrastructure, or the third-party AI.
  final NavigationSectionEnum section;

  final AdminDashboardEntity dashboard;

  final DateTime now;

  final ValueChanged<UserProfileEntity> onEditUser;

  final VoidCallback onEditUsageSettings;

  final VoidCallback onAddProvider;

  final ValueChanged<ProviderConfigEntity> onEditProvider;

  final ValueChanged<ProviderConfigEntity> onRemoveProvider;

  final void Function(ProviderConfigEntity provider, bool isEnabled)
  onProviderEnabledChanged;

  final ValueChanged<HostEntity> onEditHost;

  final ValueChanged<HostEntity> onRemoveHost;

  final void Function(HostEntity host, bool isEnabled) onHostEnabledChanged;

  final VoidCallback onAddRelay;

  final ValueChanged<RelayServerEntity> onEditRelay;

  final ValueChanged<RelayServerEntity> onRemoveRelay;

  final ValueChanged<RelayServerEntity> onPointUsersToRelay;

  final ValueChanged<String> onCopy;

  @override
  Widget build(BuildContext context) {
    return switch (section) {
      NavigationSectionEnum.infrastructure => CardColumnsComponent(
        left: [
          RelayServersCard(
            relays: dashboard.relays,
            onAdd: onAddRelay,
            onEdit: onEditRelay,
            onRemove: onRemoveRelay,
            onPointUsers: onPointUsersToRelay,
            onCopy: onCopy,
          ),
          RelayHostsCard(
            hosts: dashboard.infrastructureHosts,
            users: dashboard.users,
            relays: dashboard.relays,
            onEdit: onEditHost,
            onRemove: onRemoveHost,
            onEnabledChanged: onHostEnabledChanged,
            onCopy: onCopy,
          ),
        ],
      ),
      NavigationSectionEnum.aiProviders => CardColumnsComponent(
        left: [
          ProvidersCard(
            providers: dashboard.providers,
            relays: dashboard.relays,
            onAdd: onAddProvider,
            onEdit: onEditProvider,
            onRemove: onRemoveProvider,
            onEnabledChanged: onProviderEnabledChanged,
            onCopy: onCopy,
          ),
        ],
      ),
      _ => AdminOverviewComponent(
        dashboard: dashboard,
        now: now,
        onEditUser: onEditUser,
        onEditUsageSettings: onEditUsageSettings,
        onCopy: onCopy,
      ),
    };
  }
}
