import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'navigation_menu_item.stories.g.dart';

const meta = Meta<NavigationMenuItem>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Getting Started'))),
);
