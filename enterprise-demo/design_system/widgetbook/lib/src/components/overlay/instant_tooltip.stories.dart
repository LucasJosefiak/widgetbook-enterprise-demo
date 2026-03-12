import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'instant_tooltip.stories.g.dart';

const meta = Meta<InstantTooltip>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    child: Arg.fixed(const Text('Hover for info')),
    tooltipBuilder: Arg.fixed((context) => const Text('Content')),
  ),
);
