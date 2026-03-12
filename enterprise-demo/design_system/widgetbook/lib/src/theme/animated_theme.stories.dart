import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'animated_theme.stories.g.dart';

const meta = Meta<AnimatedTheme>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    data: Arg.fixed(ThemeData()),
    child: Arg.fixed(const Text('Themed Content')),
  ),
);
