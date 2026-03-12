import 'package:flutter/gestures.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'scrollable_client.stories.g.dart';

const meta = Meta<ScrollableClient>();

final $Default = _Story(
  name: 'Default',
  args: _Args(builder: Arg.fixed((context, p1, p2, p3) => Text('\$p1'))),
);
