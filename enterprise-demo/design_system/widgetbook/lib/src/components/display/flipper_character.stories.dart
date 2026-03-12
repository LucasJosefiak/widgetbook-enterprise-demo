import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'flipper_character.stories.g.dart';

const meta = Meta<FlipperCharacter>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    charset: Arg.fixed(FlipperCharset.numbers),
    curve: Arg.fixed(Curves.linear),
  ),
);
