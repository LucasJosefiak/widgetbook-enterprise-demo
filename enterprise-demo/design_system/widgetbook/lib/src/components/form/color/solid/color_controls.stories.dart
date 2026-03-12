import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'color_controls.stories.g.dart';

const meta = Meta<ColorControls>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    value: Arg.fixed(ColorDerivative.fromColor(const Color(0xFF2196F3))),
  ),
);
