# Changelog

## Unreleased

- `SectionCard` is a flat, outlined panel on the page's background (no tinted surface), with a compact title row
  and `bodyPadding` (zero lets a table reach its edges).
- New panels: `MetricWidget`, `MetricsBarCard`, `DenseTableWidget` (stacks each row on phones, through
  `StackedTableRowsWidget`), `StatusDotWidget`, `CopyableTextWidget`, `RowActionsWidget`, `FormBodyWidget`,
  `FieldPairWidget`, `BarActionButton`, `CompactButtonsWidget`.
- Renamed `CustomFontBuilder`, `InverseBrightnessBuilder` and `RainbowThemeBuilder` to `CustomFontWidget`,
  `InverseBrightnessWidget` and `RainbowThemeWidget`.
- `ThemeRegistryWidget.of` became `ThemeRegistryWidget.themeOf(context, brightness)`, which returns the theme.
