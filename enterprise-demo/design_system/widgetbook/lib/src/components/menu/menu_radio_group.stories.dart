import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'menu_radio_group.stories.g.dart';

const meta = Meta<MenuRadioGroup>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    children: Arg.fixed(const [Text('Item 1'), Text('Item 2')]),
  ),
);
