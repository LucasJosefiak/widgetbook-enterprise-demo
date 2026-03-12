import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'widget_states_provider.stories.g.dart';

const meta = Meta<WidgetStatesProvider>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Hover me'))),
);
