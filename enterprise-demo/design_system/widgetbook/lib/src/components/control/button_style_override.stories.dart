import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'button_style_override.stories.g.dart';

const meta = Meta<ButtonStyleOverride>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Custom Style'))),
);
