import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'controlled_color_input.stories.g.dart';

const meta = Meta<ControlledColorInput>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    initialValue: Arg.fixed(ColorDerivative.fromColor(const Color(0xFF2196F3))),
  ),
);
