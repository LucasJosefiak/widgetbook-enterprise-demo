import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:flutter/services.dart';

part 'menu_shortcut.stories.g.dart';

const meta = Meta<MenuShortcut>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    activator: Arg.fixed(
      const SingleActivator(LogicalKeyboardKey.keyA, control: true),
    ),
  ),
);
