import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'tooltip_container.stories.g.dart';

const meta = Meta<TooltipContainer>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Add to library'))),
);
