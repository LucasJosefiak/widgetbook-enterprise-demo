import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'window_widget.stories.g.dart';

const meta = Meta<WindowWidget>();

final $Default = _Story(
  name: 'Default',
  args: _Args(bounds: Arg.fixed(const Rect.fromLTWH(0, 0, 300, 200))),
);
