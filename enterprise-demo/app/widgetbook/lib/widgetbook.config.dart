import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:widgetbook/widgetbook.dart';

import 'components.g.dart';

final config = Config(
  components: components,
  addons: [
    ViewportAddon([Viewports.none, IosViewports.iPhone13]),
    ThemeAddon<ThemeData>(
      {'Light': const ThemeData(), 'Dark': const ThemeData.dark()},
      (context, theme, child) {
        return ShadcnLayer(theme: theme, child: child);
      },
    ),
    LocaleAddon(
      ShadcnLocalizations.supportedLocales,
      ShadcnLocalizations.localizationsDelegates,
    ),
    AlignmentAddon(),
  ],
);
