import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'navigation_menu_content.stories.g.dart';

const meta = Meta<NavigationMenuContent>();

final $Default = _Story(
  name: 'Default',
  args: _Args(title: Arg.fixed(const Text('Title'))),
);
