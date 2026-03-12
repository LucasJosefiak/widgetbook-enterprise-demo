import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'raw_sortable_item_positioned.stories.g.dart';

const meta = Meta<RawSortableItemPositioned>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    offset: Arg.fixed(Offset.zero),
    child: Arg.fixed(const Text('Sortable Item')),
  ),
);
