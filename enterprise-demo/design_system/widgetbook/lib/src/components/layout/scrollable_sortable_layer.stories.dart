import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'scrollable_sortable_layer.stories.g.dart';

const meta = Meta<ScrollableSortableLayer>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    child: Arg.fixed(const Text('Sortable Content')),
    controller: Arg.fixed(ScrollController()),
  ),
);
