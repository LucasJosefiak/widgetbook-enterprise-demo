import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'sortable_drag_handle.stories.g.dart';

const meta = Meta<SortableDragHandle>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Icon(Icons.drag_handle))),
);
