import 'package:papa_johns/app/design_system/themes/pj_themes.dart';
import 'package:widgetbook/widgetbook.dart';

final addons = <WidgetbookAddon>[
  ViewportAddon([IosViewports.iPhone13, ...Viewports.all]),
  MaterialThemeAddon(
    themes: [
      WidgetbookTheme(name: 'Light', data: PJThemes.lightTheme),
      WidgetbookTheme(name: 'Dark', data: PJThemes.darkTheme),
    ],
  ),
  AlignmentAddon(),
  TextScaleAddon(initialScale: 1),
  ZoomAddon(),
];
