import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'carousel.stories.g.dart';

const meta = Meta<Carousel>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    itemBuilder: Arg.fixed((context, index) => Text('Item $index')),
    transition: Arg.fixed(const CarouselTransition.sliding()),
  ),
);
