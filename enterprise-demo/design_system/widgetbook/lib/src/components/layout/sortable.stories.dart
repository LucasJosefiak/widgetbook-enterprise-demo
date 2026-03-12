import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'sortable.stories.g.dart';

const meta = Meta<Sortable>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    data: Arg.fixed(SortableData<String>('item')),
    child: Arg.fixed(const Text('Drag to reorder')),
  ),
);
