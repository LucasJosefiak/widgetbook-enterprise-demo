import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'tree_view.stories.g.dart';

const meta = Meta<TreeView>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    nodes: Arg.fixed(const []),
    builder: Arg.fixed((context, value) => Text('\$value')),
  ),
);
