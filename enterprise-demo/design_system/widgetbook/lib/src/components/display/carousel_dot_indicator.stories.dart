import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'carousel_dot_indicator.stories.g.dart';

const meta = Meta<CarouselDotIndicator>();

final $Default = _Story(
  name: 'Default',
  args: _Args(controller: Arg.fixed(CarouselController())),
);
