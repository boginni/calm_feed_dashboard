# New architecture lints: what was done in calm_feed_dashboard

Against `feature_support_lib` at `8f8b434`.

## Enabled in `analysis_options.yaml`

`repository_takes_no_functions`, `data_store_holds_state`, `factory_without_io`,
`repository_methods_return_future`, `avoid_dart_io`, `max_two_plain_checks`,
`avoid_negated_if`, `avoid_nested_ternary`, `plain_collection_elements`,
`avoid_map_entry_pattern`, `blank_line_around_collection_for`,
`avoid_if_wrapping_if`, `assets_in_assets_package`.

`doc_comment_shape` is listed, set to `false` (see below).

These reported nothing in this project: `repository_takes_no_functions`,
`data_store_holds_state`, `factory_without_io`, `repository_methods_return_future`,
`avoid_dart_io` (the only `dart:io` import is in `packages/app_assets/scripts/`,
outside `lib/`), `avoid_nested_ternary`, `avoid_if_wrapping_if`,
`assets_in_assets_package`. The plugin is running: the other rules do report.

## Fixed

- `avoid_map_entry_pattern` (5): `for (final MapEntry(key:, value:) in …)` →
  a named entry (`firestoreField`, `plainField`, `changedField`) with `.key` / `.value`.
- `plain_collection_elements` (10): filtering moved out of the collection
  literal into named locals or `.where` (`consentedProviderIds`,
  `demoDeviceDocuments`, `foundDocuments`, `shownIndicesTopFirst`, …).
  `MapReadingFormat.integers` became a plain loop, because a `.where` on
  `value is num` doesn't promote and would have needed a cast.
- `max_two_plain_checks` / `avoid_negated_if` (10): named locals (`canRetry`,
  `isNarrow`, `doesCallRealApi`, `isKeyFromRelayEnvironment`, `isAllowed && isChosen`).
- `blank_line_around_collection_for` (9): blank lines added.
- `name_what_it_is` (5, from the stricter bool rule): `mustExist` →
  `needsExistingDocument`, `usesCustomFont` → `shouldUseCustomFont`, a
  parameter `trainsOnData` → `doesTrainOnData`. Two `final bool flag` switch
  patterns now bind no name (`bool() => …`, and an `is bool` check), since no
  question-shaped name fits a bool that can be either value (`isTrue` would be
  misleading).

`dart analyze`: from 41 issues before (the updated `name_what_it_is`) down to
36, all of them the lint bug below. `flutter test`: 28 pass and 5 goldens fail,
on a clean `main` as well. The pixel diffs are identical with and without these
changes, so the goldens were already out of date before this work.

## Lint bug: `name_what_it_is` reports a setter's `value`

The README and CHANGELOG say an empty noun is "fine as a setter's value", but
`NamedVariableVisitor` computes `isOfSetter` and `NameWhatItIs.checkParameter`
never reads it. Every `set state(XState value)` in every store is reported
(36 here). The code is unchanged: once the rule honours `isOfSetter`, these go
away with no edits. Probable fix, in `name_what_it_is.dart`'s `checkParameter`:

```dart
final isEmptyNounOfSetter = isOfSetter && emptyNouns.contains(name.lexeme);
if (isEmptyNounOfSetter && isBool == false) return;
```

(For `set isSaving(bool value)` the bool question rule still applies, which
probably isn't wanted for setters either.)

## Not applied: `doc_comment_shape` (347 reports)

339 are "reads like a comment" and 8 are shape issues. In this project the
`///` docs are mostly on entity fields and record the relay's schema: units
(`Dollars per million input tokens`), what null means (`null is no limit`),
Firestore paths (`providers/{id}`), and which side writes a field. CLAUDE.md
allows exactly that kind of `///`. Clearing the rule means deciding, doc by
doc, whether to rename (`priceInPerMillion` → `dollarsPerMillionInputTokens`,
which spreads through models, stores and tests), add a type for "null means
none", or rewrite the doc with a `[reference]` / `QUIRK:` tag. That is a
large refactor that needs judgement, so I didn't start it unasked. Suggestions:

- Leave it off here, or turn it on and work through it one feature folder at a time.
- Consider letting the rule accept a short field doc that states a unit or
  what null means, or adding a `SCHEMA:`-style tag, because these facts
  have no better home in Dart.

## Suggestions for the lints

- `questionWords`: third-person verbs (`usesCustomFont`, `trainsOnData`,
  `allowsGpuHosts` (accepted only because it's a field)) and `must…`
  read as questions too. Today parameters have to be renamed to `does…`
  while the field they set keeps the verb form, so the two names drift apart.
- `plain_collection_elements` flags the common `for (x in xs) if (x is T) x`
  idiom. The fix is fine (`whereType`), but when the filter needs type
  promotion the result is a loop of statements, which is longer.
- `/tmp` naming: parallel sessions writing `dart analyze` output to the same
  `/tmp` file overwrote each other once. Not a lint issue, just a note for
  broadcast runs.
