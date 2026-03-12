import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'collapsible_trigger.stories.g.dart';

const meta = Meta<CollapsibleTrigger>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Toggle Section'))),
);
