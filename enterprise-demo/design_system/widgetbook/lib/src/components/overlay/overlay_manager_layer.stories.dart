import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'overlay_manager_layer.stories.g.dart';

const meta = Meta<OverlayManagerLayer>();

final $Default = _Story(
  name: 'Default',
  args: _Args(
    popoverHandler: Arg.fixed(OverlayHandler.popover),
    tooltipHandler: Arg.fixed(OverlayHandler.popover),
    menuHandler: Arg.fixed(OverlayHandler.popover),
    child: Arg.fixed(const Center(child: Text('App Content'))),
  ),
);
