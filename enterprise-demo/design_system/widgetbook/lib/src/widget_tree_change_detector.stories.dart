import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'widget_tree_change_detector.stories.g.dart';

const meta = Meta<WidgetTreeChangeDetector>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    child: Arg.fixed(const Text('Monitored Widget')),
    onWidgetTreeChange: Arg.fixed(() {}),
  ),
);
