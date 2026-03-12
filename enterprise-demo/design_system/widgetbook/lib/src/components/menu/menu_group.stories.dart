import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'menu_group.stories.g.dart';

const meta = Meta<MenuGroup>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    children: Arg.fixed(const []),
    builder: Arg.fixed((context, value) => Text('\$value')),
  ),
);
