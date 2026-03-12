import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'hsv_color_slider.stories.g.dart';

const meta = Meta<HSVColorSlider>();

final $Default = _Story(
  name: 'Default',
  args: _Args(value: Arg.fixed(const HSVColor.fromAHSV(1.0, 200, 0.8, 0.9))),
);
