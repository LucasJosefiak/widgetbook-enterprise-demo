import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'drawer_overlay.stories.g.dart';

const meta = Meta<DrawerOverlay>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    child: Arg.fixed(
      const Padding(padding: EdgeInsets.all(16), child: Text('Drawer Overlay')),
    ),
  ),
);
