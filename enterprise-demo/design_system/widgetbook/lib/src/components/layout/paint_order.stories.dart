import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'paint_order.stories.g.dart';

const meta = Meta<PaintOrder>();

final $Default = _Story(
  name: 'Default',
  args: _Args(child: Arg.fixed(const Text('Layered Content'))),
);
