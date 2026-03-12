import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'tab_child_widget.stories.g.dart';

const meta = Meta<TabChildWidget>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Account settings'))),
);
