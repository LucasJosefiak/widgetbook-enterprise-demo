import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'item_picker_option.stories.g.dart';

const meta = Meta<ItemPickerOption>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    value: Arg.fixed('option1'),
    child: Arg.fixed(const Text('Apple')),
  ),
);
