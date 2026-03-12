import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'select_item_button.stories.g.dart';

const meta = Meta<SelectItemButton>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    value: Arg.fixed('option1'),
    child: Arg.fixed(const Text('Select a theme')),
  ),
);
