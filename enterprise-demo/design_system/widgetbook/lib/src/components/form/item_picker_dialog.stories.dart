import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'item_picker_dialog.stories.g.dart';

const meta = Meta<ItemPickerDialog>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    items: Arg.fixed(ItemList<String>(['Option 1', 'Option 2'])),
    builder: Arg.fixed((context, value) => Text('\$value')),
  ),
);
