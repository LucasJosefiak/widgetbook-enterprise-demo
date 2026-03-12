import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'menu_checkbox.stories.g.dart';

const meta = Meta<MenuCheckbox>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Show Bookmarks Bar'))),
);
