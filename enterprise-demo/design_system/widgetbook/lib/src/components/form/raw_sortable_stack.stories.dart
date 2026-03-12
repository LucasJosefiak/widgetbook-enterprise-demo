import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'raw_sortable_stack.stories.g.dart';

const meta = Meta<RawSortableStack>();

final $Default = _Story(
  name: 'Default',
  args: _Args(children: Arg.fixed(const [Text('Item 1'), Text('Item 2')])),
);
