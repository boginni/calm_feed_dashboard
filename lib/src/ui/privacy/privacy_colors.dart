import 'package:flutter/material.dart';

import 'privacy_tone_enum.dart';

/// Fixed colours for each privacy tone, the same in any theme: green is private, amber is readable by Calm Feed or unclear, red is
/// exposed.
class PrivacyColors {
  const PrivacyColors({required this.brightness});

  final Brightness brightness;

  bool get _isDark => brightness == Brightness.dark;

  Color foregroundOf(PrivacyToneEnum tone) {
    return switch (tone) {
      PrivacyToneEnum.private =>
        _isDark ? const Color(0xFF8BD8A0) : const Color(0xFF1B6B3A),
      PrivacyToneEnum.caution =>
        _isDark ? const Color(0xFFF2C46D) : const Color(0xFF7A5300),
      PrivacyToneEnum.exposed =>
        _isDark ? const Color(0xFFFFB4AB) : const Color(0xFFB3261E),
    };
  }

  Color backgroundOf(PrivacyToneEnum tone) {
    return switch (tone) {
      PrivacyToneEnum.private =>
        _isDark ? const Color(0xFF12301D) : const Color(0xFFE3F4E8),
      PrivacyToneEnum.caution =>
        _isDark ? const Color(0xFF3A2C08) : const Color(0xFFFFF1D6),
      PrivacyToneEnum.exposed =>
        _isDark ? const Color(0xFF4A1512) : const Color(0xFFFCE4E1),
    };
  }

  IconData iconOf(PrivacyToneEnum tone) {
    return switch (tone) {
      PrivacyToneEnum.private => Icons.lock_outline,
      PrivacyToneEnum.caution => Icons.visibility_outlined,
      PrivacyToneEnum.exposed => Icons.warning_amber_rounded,
    };
  }
}
