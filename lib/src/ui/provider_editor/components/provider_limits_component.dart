import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../controllers/provider_form_store.dart';

/// An API's daily allowance and prices, in the API editor.
class ProviderLimitsComponent extends StatelessWidget {
  const ProviderLimitsComponent({
    super.key,
    required this.store,
    required this.isEditable,
  });

  final ProviderFormStore store;

  final bool isEditable;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final decimals = [FilteringTextInputFormatter.allow(RegExp('[0-9.,]'))];

    return Column(
      spacing: 12,
      children: [
        TextField(
          controller: store.dailyRequestsController,
          enabled: isEditable,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            labelText: l10n.requests_a_day,
            helperText: l10n.empty_is_no_limit,
          ),
        ),
        Row(
          spacing: 12,
          children: [
            Expanded(
              child: TextField(
                controller: store.priceInController,
                enabled: isEditable,
                keyboardType: TextInputType.number,
                inputFormatters: decimals,
                decoration: InputDecoration(
                  labelText: l10n.input_price,
                  helperText: l10n.price_unit,
                ),
              ),
            ),
            Expanded(
              child: TextField(
                controller: store.priceOutController,
                enabled: isEditable,
                keyboardType: TextInputType.number,
                inputFormatters: decimals,
                decoration: InputDecoration(
                  labelText: l10n.output_price,
                  helperText: l10n.price_unit,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
