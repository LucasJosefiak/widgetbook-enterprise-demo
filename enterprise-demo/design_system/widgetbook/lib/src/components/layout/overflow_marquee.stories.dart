import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'overflow_marquee.stories.g.dart';

const meta = Meta<OverflowMarquee>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    child: Arg.fixed(
      const Text(
        'This is a scrolling marquee text that overflows its container',
      ),
    ),
  ),
);
