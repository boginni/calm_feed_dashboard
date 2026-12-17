import 'dart:convert';

import 'package:error_handler_with_result/error_handler_with_result.dart';

import 'provider_privacy_entity.dart';
import 'provider_status_entity.dart';

/// An LLM API the relay may ask, as an admin set it up (`providers/{id}`).
class ProviderConfigEntity {
  const ProviderConfigEntity({
    required this.id,
    this.isFree = false,
    this.baseUrl = '',
    this.model = '',
    this.dailyRequests,
    this.priceInPerMillion = 0,
    this.priceOutPerMillion = 0,
    this.extraBody = const {},
    this.isEnabled = true,
    this.order = 0,
    this.keyEnv = '',
    this.hasKey = false,
    this.privacy = const ProviderPrivacyEntity(),
    this.isTest = false,
    this.resultLifetimeSeconds,
    this.relayId = '',
    this.status,
  });

  /// Also its name: lowercase letters, digits and dashes.
  final String id;

  /// The only relay that uses it; empty for every relay.
  final String relayId;

  final bool isFree;

  /// The OpenAI-compatible API's address, such as `https://api.groq.com/openai/v1`.
  final String baseUrl;

  final String model;

  /// The free tier's daily allowance; null when it has none.
  final int? dailyRequests;

  /// Dollars per million input tokens.
  final double priceInPerMillion;

  /// Dollars per million output tokens.
  final double priceOutPerMillion;

  /// Extra fields for every request, such as turning a model's thinking off.
  final Map<String, Object?> extraBody;

  final bool isEnabled;

  /// Tried in this order within its tier.
  final int order;

  /// The relay's environment variable holding the key, for APIs set up before the dashboard.
  final String keyEnv;

  /// Whether a key was set in the dashboard, or the relay reports having one.
  final bool hasKey;

  /// What users are told before agreeing to send it titles.
  final ProviderPrivacyEntity privacy;

  /// A test provider: the relay answers with random verdicts and calls nothing.
  final bool isTest;

  /// How long its verdicts stay valid; null is forever. Test providers default to 10 minutes on the relay.
  final int? resultLifetimeSeconds;

  /// What a test provider is saved with, since it calls no address and no model.
  static const testAddress = 'https://test.invalid';

  static const testModel = 'random';

  /// Today's numbers, as the relay last reported them; null until it has.
  final ProviderStatusEntity? status;

  /// What `providers/{id}` and `hosts/{id}` accept as an id.
  static bool isValidId(String id) {
    return RegExp(r'^[a-z0-9][a-z0-9-]{0,39}$').hasMatch(id);
  }

  /// HTTPS, since the key travels with every call; plain HTTP only on the relay's own machine.
  static bool isValidAddress(String baseUrl) {
    return RegExp(
      r'^(https://.+|http://(127[.]0[.]0[.]1|localhost)(:[0-9]+)?(/.*)?)$',
    ).hasMatch(baseUrl);
  }

  /// The extra request fields typed as JSON; empty text is none.
  static Result<Map<String, Object?>> extraBodyOf(String text) {
    if (text.trim().isEmpty) {
      return const Result.success({});
    }

    try {
      final decoded = jsonDecode(text);

      if (decoded is Map<String, Object?>) {
        return Result.success(decoded);
      }

      throw const FormatException('not a JSON object');
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }
}
