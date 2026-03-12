import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'hsl_color_slider.stories.g.dart';

const meta = Meta<HSLColorSlider>();

final $Default = _Story(
  name: 'Default',
  args: _Args(color: Arg.fixed(const HSLColor.fromAHSL(1.0, 200, 0.8, 0.5))),
);
