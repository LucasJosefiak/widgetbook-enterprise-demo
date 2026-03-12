import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'swiper.stories.g.dart';

const meta = Meta<Swiper>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    builder: Arg.fixed((context) => const Text('Content')),
    handler: Arg.fixed(SwiperHandler.drawer),
    child: Arg.fixed(const Center(child: Text('Swipe me'))),
  ),
);
