import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'navigation_collapsible.stories.g.dart';

const meta = Meta<NavigationCollapsible>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    label: Arg.fixed(const Text('Label')),
    children: Arg.fixed(const [Text('Item 1'), Text('Item 2')]),
  ),
);
