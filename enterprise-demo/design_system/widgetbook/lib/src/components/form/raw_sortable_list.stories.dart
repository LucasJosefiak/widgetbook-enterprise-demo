import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'raw_sortable_list.stories.g.dart';

const meta = Meta<RawSortableList>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    delegate: Arg.fixed(
      SortableChildListDelegate<String>([
        'item1',
        'item2',
      ], (context, index, item) => Text(item)),
    ),
    builder: Arg.fixed((context, index, value) => Text(value)),
  ),
);
