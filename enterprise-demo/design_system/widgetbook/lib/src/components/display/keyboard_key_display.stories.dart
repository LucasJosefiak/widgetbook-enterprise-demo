import 'package:flutter/services.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'keyboard_key_display.stories.g.dart';

const meta = Meta<KeyboardKeyDisplay>();

final $Default = _Story(
  name: 'Default',
  args: _Args(keyboardKey: Arg.fixed(LogicalKeyboardKey.keyA)),
);
