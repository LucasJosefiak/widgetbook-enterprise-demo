import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'menu_label.stories.g.dart';

const meta = Meta<MenuLabel>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('My Account'))),
);
