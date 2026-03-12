import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'drawer_wrapper.stories.g.dart';

const meta = Meta<DrawerWrapper>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    child: Arg.fixed(
      const Padding(padding: EdgeInsets.all(16), child: Text('Drawer Content')),
    ),
    size: Arg.fixed(const Size(200, 200)),
  ),
);
