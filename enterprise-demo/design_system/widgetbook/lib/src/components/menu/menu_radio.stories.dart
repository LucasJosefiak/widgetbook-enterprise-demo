import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'menu_radio.stories.g.dart';

const meta = Meta<MenuRadio>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    value: Arg.fixed('option1'),
    child: Arg.fixed(const Text('Light')),
  ),
);
