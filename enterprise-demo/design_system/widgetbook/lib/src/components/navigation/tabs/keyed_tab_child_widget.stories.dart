import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'keyed_tab_child_widget.stories.g.dart';

const meta = Meta<KeyedTabChildWidget>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    key: Arg.fixed('option1'),
    child: Arg.fixed(const Text('Analytics dashboard')),
  ),
);
