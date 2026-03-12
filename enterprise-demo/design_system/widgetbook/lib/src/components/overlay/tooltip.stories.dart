import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'tooltip.stories.g.dart';

const meta = Meta<Tooltip>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    child: Arg.fixed(const Text('Hover me')),
    tooltip: Arg.fixed((context) => const Text('Content')),
  ),
);
