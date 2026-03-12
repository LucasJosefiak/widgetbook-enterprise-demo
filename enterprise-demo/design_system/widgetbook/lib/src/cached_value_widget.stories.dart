import 'package:widgetbook/widgetbook.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

part 'cached_value_widget.stories.g.dart';

const meta = Meta<CachedValueWidget>();

final $Default = _Story<String>(
  name: 'Default',
  args: _Args<String>(
    value: Arg.fixed('option1'),
    builder: Arg.fixed((context, value) => Text('\$value')),
  ),
);
