import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'context_menu.stories.g.dart';

const meta = Meta<ContextMenu>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    child: Arg.fixed(
      const SizedBox(
        width: 300,
        height: 150,
        child: Center(child: Text('Right click here')),
      ),
    ),
    items: Arg.fixed(const []),
  ),
);
