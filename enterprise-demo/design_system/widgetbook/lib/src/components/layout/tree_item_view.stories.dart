import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'tree_item_view.stories.g.dart';

const meta = Meta<TreeItemView>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Documents'))),
);
