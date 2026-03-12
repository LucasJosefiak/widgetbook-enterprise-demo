import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'item_picker.stories.g.dart';

const meta = Meta<ItemPicker>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    items: Arg.fixed(ItemList<String>(['Option 1', 'Option 2'])),
    builder: Arg.fixed((context, value) => Text('\$value')),
  ),
);
