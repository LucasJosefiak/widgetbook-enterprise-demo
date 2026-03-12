import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'slider.stories.g.dart';

const meta = Meta<Slider>();

final $Default = _Story(
  name: 'Default',
  args: _Args(value: Arg.fixed(const SliderValue.single(0.5))),
);
