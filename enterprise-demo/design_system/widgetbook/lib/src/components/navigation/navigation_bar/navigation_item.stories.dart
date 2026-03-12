import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'navigation_item.stories.g.dart';

const meta = Meta<NavigationItem>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Dashboard'))),
);
